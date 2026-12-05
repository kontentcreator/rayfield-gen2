#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
RAYFIELD_DIR="$SCRIPT_DIR/../rayfield-gen2-main"
BUNDLE_SOURCE="$RAYFIELD_DIR/build/bundled.luau"
BUNDLE_TARGET="$SCRIPT_DIR/rayfield-gen2-apollo.luau"
TEMP_TARGET="$BUNDLE_TARGET.tmp"

make -C "$RAYFIELD_DIR" bundle

{
	cat <<'HEADER'
-- Apollo V2 bundle of Rayfield Gen2.
-- Copyright (c) 2026 Corridon Capital. Distributed under Mozilla Public License 2.0.
-- Full license text: RAYFIELD-LICENSE in this directory.
-- Generated from ../rayfield-gen2-main/src; rebuild with build-rayfield-bundle.sh.
HEADER
	cat "$BUNDLE_SOURCE"
} > "$TEMP_TARGET"

mv "$TEMP_TARGET" "$BUNDLE_TARGET"
cp "$RAYFIELD_DIR/LICENSE" "$SCRIPT_DIR/RAYFIELD-LICENSE"
