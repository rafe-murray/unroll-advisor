"""Unit tests for the verbose-asm parser. Run from advisor/:
python3 -m unittest discover tests"""

import unittest

from unroll_advisor.asmblocks import find_loop_body, parse_asm, to_top_label

# Trimmed llc -O3 output (ELF): a two-block tagged loop with a .Ltmp label,
# .loc lines and a jump to the exit after its backedge (dropped from the
# body), next to a block from an unrelated loop.
ELF = """\
main:                                   # @main
# %bb.0:
\tpushq\t%rbp
.LBB0_2:                                # %outer
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
\tmovl\t$0, %eax
.LBB0_4:                                # %ua3_0_0
                                        #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
\t.loc\t1 6 38 is_stmt 1                # k.c:6:38 @[ k.c:9:35 ]
.Ltmp3:
\tvmovupd\t(%r15,%r13,8), %ymm6
\tvfmadd213pd\t(%r8,%r13,8), %ymm2, %ymm6 # ymm6 = (ymm2 * ymm6) + mem
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
\t.loc\t1 5 7                           # k.c:5:7 @[ k.c:9:35 ]
\taddq\t$16, %r13
\tcmpq\t%r13, %rcx
\tjne\t.LBB0_4
\tjmp\t.LBB0_9
# %bb.6:                                # %ua7_0_0.exit
                                        #   in Loop: Header=BB0_2 Depth=1
\tincl\t%eax
"""

# Mach-O spells labels without the dot and comments with ##.
MACHO = """\
LBB0_4:                                 ## %ua0_1_0
                                        ## =>This Inner Loop Header: Depth=1
\tvaddsd\t(%rdi,%rax,8), %xmm0, %xmm0
\tincq\t%rax
\tcmpq\t%rax, %rsi
\tjne\tLBB0_4
"""


class ParseTest(unittest.TestCase):
    def test_elf_two_block_loop(self):
        body = find_loop_body(parse_asm(ELF), 3, 0)
        self.assertIsNotNone(body)
        self.assertEqual(len(body.blocks), 2)
        self.assertEqual(body.opcodes(),
                         ("vmovupd", "vfmadd213pd", "addq", "cmpq", "jne"))
        self.assertEqual(body.insts[1], "vfmadd213pd\t(%r8,%r13,8), %ymm2, %ymm6")
        self.assertTrue(body.names_ok)
        self.assertEqual(body.locs, [("k.c", 6), ("k.c", 5)])
        self.assertTrue(body.loc_ok("src/k.c", 5))
        self.assertFalse(body.loc_ok("k.c", 9))
        self.assertIsNone(body.loc_ok("other.c", 5))

    def test_elf_missing_instance(self):
        self.assertIsNone(find_loop_body(parse_asm(ELF), 3, 1))
        # ua7's block is in the outer loop, not the header of a machine loop.
        self.assertIsNone(find_loop_body(parse_asm(ELF), 7, 0))

    def test_macho(self):
        body = find_loop_body(parse_asm(MACHO), 0, 1)
        self.assertIsNotNone(body)
        self.assertEqual(body.text.splitlines()[-1], "jne\tLBB0_4")

    def test_top_label(self):
        # String constants: ELF .L.str.5 and Mach-O L_.str.5 contain dots.
        asm = ("leaq\t.L.str.5(%rip), %rsi\nleaq\tL_.str.5(%rip), %rsi\n"
               "vaddpd\t.LCPI0_0(%rip), %ymm0, %ymm0\njne\t.LBB0_4\njne\tLBB0_4\n")
        self.assertEqual(to_top_label(asm), ".Lua_top:\n" + (
            "leaq\t.Lua_top(%rip), %rsi\nleaq\t.Lua_top(%rip), %rsi\n"
            "vaddpd\t.Lua_top(%rip), %ymm0, %ymm0\njne\t.Lua_top\njne\t.Lua_top\n"))


if __name__ == "__main__":
    unittest.main()
