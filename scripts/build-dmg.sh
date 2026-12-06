#!/bin/bash
set -euo pipefail
task_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
task_app="$task_root/dist/DSH Always On.app"
if ! python3 -c 'import dmgbuild' 2>/dev/null; then
    printf 'Install dmgbuild in the active Python environment before packaging.\n' >&2
    exit 1
fi
bash "$task_root/scripts/build-app.sh"
task_stage=$(mktemp -d "$task_root/dist/dmg-stage.XXXXXX")
trap 'rm -rf -- "$task_stage"' EXIT
swift "$task_root/scripts/dmg/DrawBackground.swift" "$task_stage"
tiffutil -cathidpicheck "$task_stage/background-1x.tiff" "$task_stage/background-2x.tiff" -out "$task_stage/Installer.tiff"
# Keep each generated installer; never replace a pre-existing distribution artifact.
task_version=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$task_app/Contents/Info.plist")
[[ "$task_version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { printf 'Invalid App version\n' >&2; exit 1; }
task_image="$task_root/dist/DSH-Always-On-$task_version-arm64-$(date +%Y%m%d-%H%M%S).dmg"
python3 -m dmgbuild -s "$task_root/scripts/dmg/settings.py" \
    -D "app=$task_app" -D "background=$task_stage/Installer.tiff" \
    'DSH Always On · 安装' "$task_image"
hdiutil verify "$task_image"
printf 'Built: %s\n' "$task_image"
