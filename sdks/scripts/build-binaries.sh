#!/usr/bin/env bash
# build-binaries.sh — cross-compile b4n1-notary to the 7 supported platforms
# and copy the same artefact into every wrapper (one binary, N wrappers).
#
# Reuses `bash cli.sh zig zigbuild <crate> <target>` (zig + cargo-zigbuild).
# macOS needs the SDK (`bash cli.sh zig sdk-ensure`); without it those targets
# fail loud and the rest still build (§5).
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
CRATE="b4n1-notary"
SDK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="$ROOT_DIR/private-repos/$CRATE/target"

TARGETS=(
    "linux-amd64:x86_64-unknown-linux-musl"
    "linux-arm64:aarch64-unknown-linux-musl"
    "linux-ia32:i686-unknown-linux-musl"
    "windows-amd64:x86_64-pc-windows-gnu"
    "windows-ia32:i686-pc-windows-gnu"
    "macos-x64:x86_64-apple-darwin"
    "macos-arm64:aarch64-apple-darwin"
)

# Each wrapper has its own convention; every entry is a separate array item so
# a missing space can never merge two paths into a fictitious nested one.
WRAPPERS=(
    "python/b4n1notary/bin"
    "node/bin"
    "ruby/bin"
    "php/bin"
    "go/bin"
    "java/native"
    "csharp/native"
)

BUILD_OK=0
BUILD_FAIL=0
FAILED=""

for entry in "${TARGETS[@]}"; do
    plat="${entry%%:*}"
    target="${entry##*:}"
    echo "== zigbuild $CRATE → $plat ($target)"
    if bash "$ROOT_DIR/cli.sh" zig zigbuild "$CRATE" "$target"; then
        out_name="$CRATE"
        case "$plat" in windows-*) out_name="$CRATE.exe" ;; esac
        src="$TARGET_DIR/$target/release/$out_name"
        if [ ! -f "$src" ]; then
            echo "❌ artefacto esperado ausente: $src" >&2
            BUILD_FAIL=$((BUILD_FAIL + 1))
            FAILED="$FAILED $plat(no-artifact)"
            continue
        fi
        for w in "${WRAPPERS[@]}"; do
            dest_dir="$SDK_DIR/$w"
            mkdir -p "$dest_dir"
            # The names the wrappers resolve (no hyphen in the product token).
            if [[ "$plat" == windows-* ]]; then
                cp "$src" "$dest_dir/b4n1notary-$plat.exe"
            else
                cp "$src" "$dest_dir/b4n1notary-$plat"
            fi
        done
        echo "✅ $plat → los ${#WRAPPERS[@]} wrappers"
        BUILD_OK=$((BUILD_OK + 1))
    else
        echo "⚠️  zigbuild falló para $plat ($target)" >&2
        BUILD_FAIL=$((BUILD_FAIL + 1))
        FAILED="$FAILED $plat"
    fi
done

echo
echo "== resumen: $BUILD_OK ok / $BUILD_FAIL fallidos${FAILED:+ →$FAILED}"

# Distribution self-check: a target can compile and still not reach a wrapper.
DIST_FAIL=0
for w in "${WRAPPERS[@]}"; do
    missing=""
    for entry in "${TARGETS[@]}"; do
        plat="${entry%%:*}"
        f="$SDK_DIR/$w/b4n1notary-$plat"
        [ -f "$f" ] || f="$f.exe"
        [ -f "$f" ] || missing="$missing $plat"
    done
    if [ -z "$missing" ]; then
        echo "  ✅ $w: ${#TARGETS[@]}/${#TARGETS[@]} binarios"
    else
        echo "  ❌ $w: faltan$missing → los wrappers no están simétricos" >&2
        DIST_FAIL=1
    fi
done
[ "$DIST_FAIL" -eq 0 ] || { echo "❌ distribución incompleta: aborto" >&2; exit 1; }
[ "$BUILD_FAIL" -eq 0 ] || exit 1
