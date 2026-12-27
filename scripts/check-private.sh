#!/bin/bash
# Stops private details from being committed to this public repo.
# It checks the staged version of every tracked file. Exit code 1 means blocked.
#
# Private words live outside the repo, one per line, because the list itself
# would reveal what it protects.
set -euo pipefail

words_file="${AGENT_SETUP_PRIVATE_WORDS:-$HOME/.config/agent-setup/private-words.txt}"
cd "$(git rev-parse --show-toplevel)"

if ! command -v gitleaks >/dev/null; then
  echo "Blocked: gitleaks is not installed. Run: brew install gitleaks" >&2
  exit 1
fi
if [ ! -f "$words_file" ]; then
  echo "Blocked: no private word list at $words_file" >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/files"

# Copy the staged versions, which can differ from the files on disk.
git ls-files -z | git checkout-index -z --stdin --prefix="$tmp/files/"
# Check file names too.
git ls-files > "$tmp/files/file-names"
# Blank lines would match everything, so drop them along with comments.
grep -vE '^[[:space:]]*(#|$)' "$words_file" > "$tmp/words" || true
if [ ! -s "$tmp/words" ]; then
  echo "Blocked: the private word list is empty: $words_file" >&2
  exit 1
fi

failed=0
report() {
  if [ -n "$2" ]; then
    echo "Blocked: found $1" >&2
    echo "$2" | sed 's/^/  /' >&2
    failed=1
  fi
}

cd "$tmp/files"
report "a home folder path" \
  "$(grep -rnoE '/(Users|home)/[A-Za-z0-9._-]+' . || true)"
report "an IP address" \
  "$(grep -rnoE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' . | grep -vE ':(127\.0\.0\.1|0\.0\.0\.0)$' || true)"
report "an email address" \
  "$(grep -rnoE '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}' . | grep -vE '@example\.(com|org)$' || true)"
report "a private word" \
  "$(grep -rnoiwF -f "$tmp/words" . || true)"

if ! gitleaks dir . --redact --no-banner --log-level error --verbose >&2; then
  echo "Blocked: gitleaks found a possible secret" >&2
  failed=1
fi

exit "$failed"
