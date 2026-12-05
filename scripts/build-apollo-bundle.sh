
#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)

BUNDLE_SOURCE="$REPO_DIR/build/bundled.luau"
BUNDLE_TARGET="$REPO_DIR/rayfield-Gen2-apollo.luau"
LICENSE_SOURCE="$REPO_DIR/LICENSE"
LICENSE_TARGET="$REPO_DIR/RAYFIELD-LICENSE"

TEMP_TARGET="$BUNDLE_TARGET.tmp"
TEMP_LICENSE="$LICENSE_TARGET.tmp"

cleanup() {
    rm -f "$TEMP_TARGET" "$TEMP_LICENSE"
}

trap cleanup EXIT HUP INT TERM

if [ ! -s "$BUNDLE_SOURCE" ]; then
    echo "Error: Bundled Luau output is missing or empty." >&2
    exit 1
fi

if [ ! -f "$LICENSE_SOURCE" ]; then
    echo "Error: LICENSE file not found." >&2
    exit 1
fi

{
    cat <<'HEADER'
-- Apollo V2 bundle of Rayfield Gen2.
-- Copyright (c) 2026 Corridon Capital.
-- Distributed under Mozilla Public License 2.0.
-- Full license text: RAYFIELD-LICENSE.
-- Generated from src; rebuild with make apollo-bundle.
HEADER
    cat "$BUNDLE_SOURCE"
} > "$TEMP_TARGET"

cp "$LICENSE_SOURCE" "$TEMP_LICENSE"

mv "$TEMP_TARGET" "$BUNDLE_TARGET"
mv "$TEMP_LICENSE" "$LICENSE_TARGET"

echo "Apollo bundle generated successfully."
