"""Finding a tagged loop's machine body in llc's verbose assembly.

llc prints, for every machine basic block, the IR block it came from
(`# %ua3_0_0`, named by the unroll-advisor-mark pass) and MachineLoopInfo
comments (`# =>This Inner Loop Header`, `#   in Loop: Header=BB0_4`). The body
of tagged loop <id>, instance <k>, is the innermost machine loop whose header
is the block named ua<id>_<k>_0. The IR names of the other blocks in that
machine loop are a cross-check: codegen may add unnamed blocks, but never
blocks from another loop.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

from .toolchain import BLOCK_TRIPLE, Toolchain

_BB_LABEL = re.compile(r"^\.?L(BB\d+_\d+):(.*)$")  # ELF .LBB0_3 / Mach-O LBB0_3
_BB_COMMENT = re.compile(r"^#+\s*%bb\.\d+:(.*)$")  # fall-through block, no label
_IR_NAME = re.compile(r"#+\s*%([\w.$-]+)")
_HEADER = re.compile(r"This (?:Inner )?Loop Header")
_IN_LOOP = re.compile(r"in Loop: Header=(BB\d+_\d+)")
_LOC = re.compile(r"^\s*\.loc\s.*#+\s*(\S+):(\d+):\d+")
_INST = re.compile(r"^\s+[^\s.#]")
# ELF .LBB0_3 / .L.str.5, Mach-O LBB0_3 / L_.str.5
_JMP = re.compile(r"^jmp\s+\.?L(BB\d+_\d+)$")
_LOCAL_SYM = re.compile(r"(?<![\w$%.])\.?L[\w.$]+")
_JUMP = re.compile(r"^\s*j[a-z]*\b")
_ENCODING = re.compile(r"#\s*encoding:\s*\[([^\]]*)\]")
# Legacy prefixes that may precede an EVEX instruction (segment, address size).
_EVEX_OK_PREFIXES = {0x26, 0x2E, 0x36, 0x3E, 0x64, 0x65, 0x67}


@dataclass
class AsmBlock:
    label: str | None  # normalized, e.g. "BB0_3"; None for fall-through blocks
    ir_name: str | None
    loop_header: str | None = None  # header label of the innermost machine loop
    insts: list = field(default_factory=list)
    locs: list = field(default_factory=list)  # (file basename, line) from .loc

    def note(self, comment: str) -> None:
        if _HEADER.search(comment):
            self.loop_header = self.label
        elif m := _IN_LOOP.search(comment):
            self.loop_header = m.group(1)


def parse_asm(text: str) -> list:
    blocks: list = []
    cur: AsmBlock | None = None
    for line in text.splitlines():
        m = _BB_LABEL.match(line) or _BB_COMMENT.match(line)
        if m:
            label = m.group(1) if m.re is _BB_LABEL else None
            rest = m.group(m.re.groups)
            name = _IR_NAME.search(rest)
            cur = AsmBlock(label, name.group(1) if name else None)
            cur.note(rest)
            blocks.append(cur)
        elif cur is None:
            continue
        elif line.lstrip().startswith("#"):
            cur.note(line)
        elif m := _LOC.match(line):
            cur.locs.append((Path(m.group(1)).name, int(m.group(2))))
        elif _INST.match(line):
            cur.insts.append(line.split("#", 1)[0].strip())
    return blocks


@dataclass
class LoopBody:
    loop_id: int
    instance: int
    blocks: list
    names_ok: bool  # every named block in the machine loop belongs to this IR loop

    @property
    def insts(self) -> list:
        """The body's instructions in layout order, without unconditional jumps
        out of the loop (e.g. to the exit after the backedge's jne): they run
        once, on exit, not every iteration."""
        inside = {b.label for b in self.blocks}
        return [i for b in self.blocks for i in b.insts
                if not ((m := _JMP.match(i)) and m.group(1) not in inside)]

    @property
    def text(self) -> str:
        """AT&T assembly of the body in layout order, backedge branch included."""
        return "".join(i + "\n" for i in self.insts)

    @property
    def locs(self) -> list:
        return [loc for b in self.blocks for loc in b.locs]

    def loc_ok(self, file: str, line: int) -> bool | None:
        """Do the body's source lines span the loop's start line?"""
        lines = [ln for f, ln in self.locs if f == Path(file).name]
        if not lines:
            return None
        return min(lines) <= line <= max(lines)

    def opcodes(self) -> tuple:
        return tuple(i.split()[0] for i in self.insts)


def find_loop_body(blocks: list, loop_id: int, instance: int) -> LoopBody | None:
    own = re.compile(rf"^ua{loop_id}_{instance}_\d+$")
    headers = [b.label for b in blocks
               if b.ir_name == f"ua{loop_id}_{instance}_0" and b.loop_header == b.label]
    if len(headers) != 1:
        return None
    body = [b for b in blocks if b.loop_header == headers[0]]
    names_ok = all(b.ir_name is None or own.match(b.ir_name) for b in body)
    return LoopBody(loop_id, instance, body, names_ok)


def to_top_label(asm: str) -> str:
    """The block with every local symbol replaced by a label at its top."""
    return ".Lua_top:\n" + _LOCAL_SYM.sub(".Lua_top", asm)


def encode(tc: Toolchain, asm: str, workdir: Path) -> bytes:
    """Machine code for a block, e.g. for its size or a byte-level model.

    Local symbols (branch targets, constant pools) are pointed at a label at
    the top of the block, so the backedge gets its real short encoding.
    """
    src, obj, raw = workdir / "enc.s", workdir / "enc.o", workdir / "enc.bin"
    src.write_text(to_top_label(asm))
    tc.output([tc.tool("llvm-mc"), f"-triple={BLOCK_TRIPLE}", f"-mcpu={tc.mcpu}",
               "-filetype=obj", src, "-o", obj])
    tc.output([tc.tool("llvm-objcopy"), "-O", "binary", "--only-section=.text", obj, raw])
    return raw.read_bytes()


def is_jump(inst: str) -> bool:
    return bool(_JUMP.match(inst))


def inst_encodings(tc: Toolchain, asm: str) -> list:
    """(instruction, encoding) for each instruction of a block, from llvm-mc
    -show-encoding. A byte that waits on a fixup (a branch or constant-pool
    displacement) is None; branches are shown in their short form."""
    out = tc.output([tc.tool("llvm-mc"), f"-triple={BLOCK_TRIPLE}", f"-mcpu={tc.mcpu}",
                     "-show-encoding", "-"], input=to_top_label(asm))
    encs = []
    for line in out.splitlines():
        if m := _ENCODING.search(line):
            enc = [int(b, 16) if b.strip().startswith("0x") else None
                   for b in m.group(1).split(",")]
            encs.append((line.split("#", 1)[0].strip(), enc))
    return encs


def is_evex(enc: list) -> bool:
    """In 64-bit mode an opcode byte of 0x62 is always the EVEX escape."""
    op = next((b for b in enc if b not in _EVEX_OK_PREFIXES), None)
    return op == 0x62
