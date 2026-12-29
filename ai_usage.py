#!/usr/bin/env python3
"""EECE 578A -- collect AI session logs and count their tokens.

The HW2, HW3 and HW4 handouts ask you to submit the logs of every AI session you used for
the assignment, in an ai-logs/ directory, and to report how many tokens those
sessions used. This script does the tedious part for the tools that keep
machine-readable logs, and gives an honest estimate for the ones that do not.

    # Claude Code: every session whose working directory was inside DIR
    python3 ai_usage.py claude-code [DIR] [--copy-to ai-logs/claude-code]

    # OpenAI Codex CLI: the same, from ~/.codex/sessions
    python3 ai_usage.py codex [DIR] [--copy-to ai-logs/codex]

    # Anything else (a saved ChatGPT, Gemini or claude.ai conversation, an
    # exported Cursor or Copilot chat): an estimate from the text itself
    python3 ai_usage.py estimate ai-logs/chatgpt-*.md ai-logs/gemini.html

DIR defaults to the current directory. Each command prints a Markdown table
you can paste into your README's AI-use section.

What the numbers mean
  input        tokens the model read that were not served from a cache
  cache write  tokens written to the prompt cache (Claude Code)
  cache read   tokens re-read from the prompt cache -- usually the biggest
               number by far, and the cheapest per token
  output       tokens the model wrote, including its hidden reasoning
Estimates for plain transcripts use ~4 characters per token and count only
the text you can see. They are a lower bound: they cannot see the files a
tool read, the system prompt, or the context re-sent on every turn, which is
usually most of the real usage. Say "estimated" when you report them.

Only the Python 3 standard library is needed.
"""
import argparse
import glob
import html
import json
import os
import re
import shutil
import sys
from collections import OrderedDict


def _within(path, root):
    path, root = os.path.realpath(path), os.path.realpath(root)
    return path == root or path.startswith(root.rstrip(os.sep) + os.sep)


def _fmt(n):
    return "{:,}".format(int(n))


def _read_jsonl(path):
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                yield json.loads(line)
            except ValueError:
                continue


def _copy(files, dest, base):
    os.makedirs(dest, exist_ok=True)
    for f in files:
        rel = os.path.relpath(f, base)
        target = os.path.join(dest, rel.replace(os.sep, "__"))
        shutil.copy2(f, target)
    print("\ncopied {} log file(s) into {}/".format(len(files), dest))
    print("Read them before you submit: they contain everything the tool saw, "
          "including any file contents and paths it read.")


# --------------------------------------------------------------- Claude Code
def claude_code(args):
    base = os.path.expanduser(args.claude_dir)
    files = sorted(glob.glob(os.path.join(base, "**", "*.jsonl"), recursive=True))
    if not files:
        sys.exit("no Claude Code logs under {} -- is this the machine you "
                 "used it on?".format(base))

    sessions = OrderedDict()   # session id -> summary
    used_files = []
    for path in files:
        cwd = None
        per_msg = OrderedDict()   # message id -> (model, usage); last one wins
        first = last = None
        sid = None
        for d in _read_jsonl(path):
            if not isinstance(d, dict):
                continue
            cwd = cwd or d.get("cwd")
            sid = sid or d.get("sessionId")
            ts = d.get("timestamp")
            if ts:
                first = first or ts
                last = ts
            msg = d.get("message")
            if d.get("type") != "assistant" or not isinstance(msg, dict):
                continue
            usage = msg.get("usage")
            if not isinstance(usage, dict):
                continue
            # Claude Code writes one line per content block of a response, all
            # carrying the same message id; counting each would multiply the
            # totals, so keep one record per message.
            key = msg.get("id") or d.get("requestId") or d.get("uuid")
            per_msg[key] = (msg.get("model", "?"), usage)
        if cwd is None or not _within(cwd, args.dir):
            continue
        if args.since and (last or "") < args.since:
            continue
        used_files.append(path)
        s = sessions.setdefault(sid or path, {
            "start": first, "end": last, "models": set(), "turns": 0,
            "input": 0, "cache_write": 0, "cache_read": 0, "output": 0})
        s["start"] = min(filter(None, [s["start"], first]), default=None)
        s["end"] = max(filter(None, [s["end"], last]), default=None)
        for model, u in per_msg.values():
            if model and not model.startswith("<"):
                s["models"].add(model)
            s["turns"] += 1
            s["input"] += u.get("input_tokens", 0) or 0
            s["cache_write"] += u.get("cache_creation_input_tokens", 0) or 0
            s["cache_read"] += u.get("cache_read_input_tokens", 0) or 0
            s["output"] += u.get("output_tokens", 0) or 0

    if not sessions:
        sys.exit("no Claude Code session was run inside {}. Pass the directory "
                 "you ran `claude` in.".format(os.path.realpath(args.dir)))

    print("Claude Code sessions run inside {}\n".format(os.path.realpath(args.dir)))
    print("| session | started | model(s) | API calls | input | cache write "
          "| cache read | output |")
    print("|---|---|---|---:|---:|---:|---:|---:|")
    tot = {"turns": 0, "input": 0, "cache_write": 0, "cache_read": 0, "output": 0}
    for sid, s in sessions.items():
        print("| {} | {} | {} | {} | {} | {} | {} | {} |".format(
            str(sid)[:8], (s["start"] or "?")[:16].replace("T", " "),
            ", ".join(sorted(s["models"])) or "?", s["turns"],
            _fmt(s["input"]), _fmt(s["cache_write"]), _fmt(s["cache_read"]),
            _fmt(s["output"])))
        for k in tot:
            tot[k] += s[k]
    print("| **total** | | | {} | {} | {} | {} | {} |".format(
        tot["turns"], _fmt(tot["input"]), _fmt(tot["cache_write"]),
        _fmt(tot["cache_read"]), _fmt(tot["output"])))
    print("\nSubagent sessions are included. Claude Code deletes logs older "
          "than 30 days by default, so copy them into ai-logs/ now.")
    if args.copy_to:
        _copy(used_files, args.copy_to, base)


# ----------------------------------------------------------------- Codex CLI
def _find_key(obj, key):
    """Every value stored under `key` anywhere inside obj, in order."""
    out = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            if k == key:
                out.append(v)
            out.extend(_find_key(v, key))
    elif isinstance(obj, list):
        for v in obj:
            out.extend(_find_key(v, key))
    return out


def codex(args):
    base = os.path.expanduser(args.codex_dir)
    files = sorted(glob.glob(os.path.join(base, "**", "*.jsonl"), recursive=True))
    if not files:
        sys.exit("no Codex CLI logs under {}".format(base))
    rows, used = [], []
    for path in files:
        records = list(_read_jsonl(path))
        cwds = [c for c in _find_key(records, "cwd") if isinstance(c, str)]
        if not cwds or not _within(cwds[0], args.dir):
            continue
        totals = [t for t in _find_key(records, "total_token_usage")
                  if isinstance(t, dict)]
        models = {m for m in _find_key(records, "model") if isinstance(m, str)}
        stamps = [t for t in _find_key(records, "timestamp") if isinstance(t, str)]
        if args.since and (max(stamps) if stamps else "") < args.since:
            continue
        used.append(path)
        t = totals[-1] if totals else {}   # running total; the last is final
        rows.append((os.path.basename(path), min(stamps) if stamps else "?",
                     ", ".join(sorted(models)) or "?", t))
    if not rows:
        sys.exit("no Codex session was run inside {}".format(os.path.realpath(args.dir)))
    print("Codex CLI sessions run inside {}\n".format(os.path.realpath(args.dir)))
    print("| session | started | model(s) | input | cached input | output "
          "| reasoning | total |")
    print("|---|---|---|---:|---:|---:|---:|---:|")
    keys = ["input_tokens", "cached_input_tokens", "output_tokens",
            "reasoning_output_tokens", "total_tokens"]
    tot = dict.fromkeys(keys, 0)
    for name, start, models, t in rows:
        print("| {} | {} | {} | {} |".format(name[:40], start[:16].replace("T", " "),
                                             models, " | ".join(_fmt(t.get(k, 0) or 0)
                                                                for k in keys)))
        for k in keys:
            tot[k] += t.get(k, 0) or 0
    print("| **total** | | | {} |".format(" | ".join(_fmt(tot[k]) for k in keys)))
    print("\nIf every count is 0, this Codex version logs usage differently: "
          "report the numbers `/status` shows at the end of each session instead.")
    if args.copy_to:
        _copy(used, args.copy_to, base)


# ------------------------------------------------------------------ estimate
def _visible_text(path):
    with open(path, encoding="utf-8", errors="replace") as f:
        text = f.read()
    ext = os.path.splitext(path)[1].lower()
    if ext in (".html", ".htm"):
        text = re.sub(r"(?is)<(script|style)\b.*?</\1>", " ", text)
        text = html.unescape(re.sub(r"(?s)<[^>]+>", " ", text))
    elif ext == ".json":
        try:
            data = json.loads(text)
            parts = [p for p in _find_key(data, "parts") if isinstance(p, list)]
            texts = [s for p in parts for s in p if isinstance(s, str)]
            texts += [s for s in _find_key(data, "text") if isinstance(s, str)]
            if texts:
                text = "\n".join(texts)
        except ValueError:
            pass
    return re.sub(r"\s+", " ", text)


def estimate(args):
    print("| transcript | characters | estimated tokens |")
    print("|---|---:|---:|")
    total = 0
    for path in args.files:
        n = len(_visible_text(path))
        total += n
        print("| {} | {} | ~{} |".format(path, _fmt(n), _fmt(n / 4)))
    print("| **total** | {} | ~{} |".format(_fmt(total), _fmt(total / 4)))
    print("\nThese are estimates from the visible text only (about 4 characters "
          "per token); the tool's real usage is higher. If the tool shows real "
          "counts or a cost anywhere, report those instead.")


def main():
    ap = argparse.ArgumentParser(
        description=__doc__.split("\n\n")[0],
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="See AI-LOGS.md for tool-by-tool instructions.")
    sub = ap.add_subparsers(dest="cmd", required=True)

    c = sub.add_parser("claude-code", help="Claude Code sessions (~/.claude/projects)")
    c.add_argument("dir", nargs="?", default=".",
                   help="count sessions whose working directory was inside this")
    c.add_argument("--copy-to", help="also copy the session logs here")
    c.add_argument("--since", help="only sessions active on or after this date "
                                   "(YYYY-MM-DD)")
    c.add_argument("--claude-dir", default="~/.claude/projects")
    c.set_defaults(fn=claude_code)

    x = sub.add_parser("codex", help="OpenAI Codex CLI sessions (~/.codex/sessions)")
    x.add_argument("dir", nargs="?", default=".")
    x.add_argument("--copy-to")
    x.add_argument("--since")
    x.add_argument("--codex-dir", default="~/.codex/sessions")
    x.set_defaults(fn=codex)

    e = sub.add_parser("estimate", help="estimate tokens in saved transcripts")
    e.add_argument("files", nargs="+")
    e.set_defaults(fn=estimate)

    args = ap.parse_args()
    args.fn(args)


if __name__ == "__main__":
    main()
