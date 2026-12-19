#!/usr/bin/env bash
# Repository checks. Shnitzel mode has its own checks in its own repository;
# what is left here is the front page, the radar and the plugin marketplace
# entry that points at Shnitzel.

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1
fails=0

ok()   { printf '  ok    %s\n' "$1"; }
fail() { printf '  FAIL  %s\n' "$1"; fails=$((fails+1)); }

# JSON parses
bad=""
while IFS= read -r f; do
  python3 -m json.tool "$f" > /dev/null 2>&1 || bad="$bad $f"
done < <(git ls-files '*.json')
[ -z "$bad" ] && ok "json parses" || fail "json does not parse:$bad"

# Shell syntax
bad=""
while IFS= read -r f; do
  bash -n "$f" 2> /dev/null || bad="$bad $f"
done < <(git ls-files '*.sh')
[ -z "$bad" ] && ok "shell syntax" || fail "shell syntax:$bad"

# Relative links in markdown resolve (TEMPLATE.md holds example links)
if out="$(python3 - <<'PY'
import os, re, subprocess
files = [f for f in subprocess.run(["git", "ls-files", "*.md"], capture_output=True, text=True).stdout.split() if f != "TEMPLATE.md"]
bad = []
for f in files:
    d = os.path.dirname(f)
    text = open(f, encoding="utf-8").read()
    text = re.sub(r"```.*?```", "", text, flags=re.S)
    for link in re.findall(r"\]\(([^)\s]+)\)", text):
        link = link.split("#", 1)[0]
        if not link or re.match(r"^[a-z]+:", link):
            continue
        if not os.path.exists(os.path.normpath(os.path.join(d, link))):
            bad.append(f"{f} -> {link}")
print("\n".join(bad))
PY
)"; [ -z "$out" ]; then ok "relative links resolve"; else fail "broken relative links:"; printf '%s\n' "$out" | sed 's/^/        /'; fi

# No absolute home directory paths
if git grep -nIE '(/Users/[A-Za-z]|/home/[a-z][a-z0-9_-]*/)' -- . ':!scripts/check-all.sh' > /tmp/homepaths.$$ 2>/dev/null; then
  fail "absolute home paths:"; sed 's/^/        /' /tmp/homepaths.$$
else
  ok "no absolute home paths"
fi
rm -f /tmp/homepaths.$$

printf '\n%d check(s) failed\n' "$fails"
[ "$fails" -eq 0 ]
