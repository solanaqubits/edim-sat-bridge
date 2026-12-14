#!/usr/bin/env bash
# Optional. Build the comparison tools in an external directory.
set -euo pipefail
cd "$(dirname "$0")"
export ELAN_TOOLCHAIN="$(cat lean-toolchain)"
export PATH="$(lean --print-prefix)/bin:$PATH"
dest="${1:?Usage: bash tools.sh /absolute/path/to/new/tool-directory}"
[[ $dest == /* && ! -e $dest ]] || { echo 'Use a new absolute directory.' >&2; exit 2; }
mkdir -p "$dest/bin"
pin() {
  python3 -c 'import json,sys; print(json.load(open("evidence/plan.json"))[sys.argv[1]])' "$1"
}
fetch() {
  git init -q "$dest/$1"
  git -C "$dest/$1" fetch --depth=1 "https://github.com/$2.git" "$(pin "$1")"
  git -C "$dest/$1" checkout -q --detach FETCH_HEAD
  test "$(git -C "$dest/$1" rev-parse HEAD)" = "$(pin "$1")"
}
fetch comparator leanprover/comparator
fetch landrun Zouuup/landrun
(cd "$dest/landrun" && go build -mod=readonly -o "$dest/bin/landrun" ./cmd/landrun)
(cd "$dest/comparator" && lake build lean4export comparator)
exporter="$dest/comparator/.lake/packages/lean4export"
test "$(git -C "$exporter" rev-parse HEAD)" = "$(pin lean4export)"
cp "$exporter/.lake/build/bin/lean4export" "$dest/comparator/.lake/build/bin/comparator" "$dest/bin/"
printf 'Tools ready in %s/bin\n' "$dest"
