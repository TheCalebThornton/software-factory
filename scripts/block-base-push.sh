#!/usr/bin/env sh
# PreToolUse hook for Antigravity: block direct `git push` to main or master.
# Emits protojson-compatible camelCase JSON on stdout and exits 0.

python3 -c '
import json, re, sys

try:
    payload = json.load(sys.stdin)
except Exception:
    print(json.dumps({"decision": "allow"}))
    sys.exit(0)

cmd = ((payload.get("toolCall") or {}).get("args") or {}).get("CommandLine") or ""
if re.search(r"\bgit\s+push\b", cmd) and re.search(
    r"(?:\s|:)(?:refs/heads/)?(?:main|master)(?:\s|$)", cmd
):
    print(
        json.dumps(
            {
                "decision": "deny",
                "reason": "Direct pushes to main/master are blocked by the software-factory hook. Push to a feature branch and open a pull request instead.",
            }
        )
    )
else:
    print(json.dumps({"decision": "allow"}))
'
