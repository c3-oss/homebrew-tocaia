#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

repo=c3-oss/tocaia
release=$(gh api "repos/$repo/releases/latest")
tag=$(jq -er 'select(.draft == false and .prerelease == false) | .tag_name' <<< "$release")
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
version=${tag#v}
file=Casks/tocaia.rb
current=$(awk -F'"' '/^  version / {print $2}' "$file")
if [[ $version == "$current" && ${1:-} != --verify ]]; then exit 0; fi
python3 - "$version" "$current" <<'PYTHON'
import sys

latest, current = (tuple(map(int, value.split("."))) for value in sys.argv[1:])
if latest < current:
    sys.exit("The published version is older than the cask.")
PYTHON

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
dmg=Tocaia-macOS-arm64.dmg
url="https://github.com/$repo/releases/download/$tag"
for name in "$dmg" "$dmg.sha256"; do
    curl -fsSL --retry 3 --proto '=https' --proto-redir '=https' "$url/$name" -o "$tmp/$name"
done
sum=$(shasum -a 256 "$tmp/$dmg" | awk '{print $1}')
[[ $(cat "$tmp/$dmg.sha256") == "$sum  $dmg" ]]
[[ $(jq -er --arg name "$dmg" '.assets[] | select(.name == $name) | .digest' <<< "$release") == "sha256:$sum" ]]
if [[ $version == "$current" ]]; then
    grep -Fx "  sha256 \"$sum\"" "$file"
    exit 0
fi
sed -E "s/^  version .*/  version \"$version\"/; s/^  sha256 .*/  sha256 \"$sum\"/" "$file" > "$tmp/cask"
cp "$tmp/cask" "$file"
