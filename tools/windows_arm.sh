#!/usr/bin/env bash
set -euo pipefail
version=0.0.28
here=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$1"
out=$(cd "$1" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
git -c core.autocrlf=false -c core.longpaths=true clone -q --depth 1 --branch "v$version" --filter=blob:none --sparse https://github.com/anomalyco/blood.git "$work/blood"
git -C "$work/blood" sparse-checkout set pkg/abi pkg/audio pkg/color pkg/gpu pkg/motion pkg/ui
mkdir -p "$work/space/app"
cp -r "$work/blood/pkg" "$work/space/pkg"
cp -r "$here"/*.blood "$here/icon.ico" "$here/tools" "$work/space/app/"
cd "$work/space"
rm -rf pkg/abi/export_tests pkg/audio/sfx pkg/ui/{android,desktop,examples,terminal,web}
find pkg app -name '*_tests.blood' -delete
find pkg -name package.blood -exec sed -i -E '/^ *test_deps: \[Dep \{ name: "verify" \}\]/d' {} +
sed -i -E 's/, source: \.Blood//; s/, allow_callbacks: \[[^]]*\]//' app/package.blood
echo 'Workspace { members: ["app", "pkg/**"] }' > workspace.blood
export BLOOD_CPU=generic
blood build brother_crimson.main --target windows-arm64 -o "$(cygpath -m "$out")/brother-crimson.exe"
blood build brother_crimson.preview.main --target windows-arm64 -o "$(cygpath -m "$out")/preview.exe"
