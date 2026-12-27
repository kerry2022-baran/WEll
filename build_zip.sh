#!/bin/sh
set -eu
PROJECT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$PROJECT_DIR"
/usr/bin/zip -qr "$PROJECT_DIR/Well.zip" Well.xcodeproj Well README.md build_zip.sh .gitignore codemagic.yaml
printf 'created %s\n' "$PROJECT_DIR/Well.zip"
