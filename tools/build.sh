#!/usr/bin/env bash
# Builds every program of the repository into build/. Usage: tools/build.sh [name...]
# A name is a namespace, for example simpleclient.simple_ij. The executable gets the same name.
set -eu
cd "$(dirname "$0")/.."
mkdir -p build
names=("$@")
if [ ${#names[@]} -eq 0 ]; then
    mapfile -t names < <(grep -rl --include='*.blood' '^pub fn main()' simpledb simpleclient tools | xargs sed -n 's/^namespace //p' | sort)
fi
printf '%s\n' "${names[@]}" | xargs -P "$(nproc)" -I{} sh -c 'blood build "$1.main" -o "build/$1" >"build/$1.log" 2>&1 && rm "build/$1.log" || { echo "FAILED: $1"; cat "build/$1.log"; exit 1; }' sh {}
echo "built ${#names[@]} program(s) in build/"
