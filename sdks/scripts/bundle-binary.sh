#!/usr/bin/env bash
# bundle-binary.sh — put a built b4n1-notary into the Python package so that
# `pip install b4n1-notary` works on any machine with no extra steps.
#
#   sdks/scripts/bundle-binary.sh --binary <path> [--os linux] [--arch amd64]
#
# Exit: 0 ok · 2 usage · 3 the binary is not runnable here (no cross-bundling).
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG="$HERE/../python/b4n1notary/bin"

BINARY=""
case "$(uname -s)" in
    Linux)  OS=linux ;;
    Darwin) OS=macos ;;
    MINGW*|MSYS*|CYGWIN*) OS=windows ;;
    *) OS="" ;;
esac
case "$(uname -m)" in
    x86_64|amd64) ARCH=amd64 ;;
    aarch64|arm64) ARCH=arm64 ;;
    i386|i686) ARCH=ia32 ;;
    *) ARCH="" ;;
esac

while [[ $# -gt 0 ]]; do
    case "$1" in
        --binary) BINARY="${2:-}"; shift 2 ;;
        --os) OS="${2:-}"; shift 2 ;;
        --arch) ARCH="${2:-}"; shift 2 ;;
        -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
        *) echo "argumento desconocido: $1" >&2; exit 2 ;;
    esac
done

[[ -n "$BINARY" ]] || { echo "--binary es obligatorio" >&2; exit 2; }
[[ -f "$BINARY" ]] || { echo "no existe el binario: $BINARY" >&2; exit 2; }
[[ -n "$OS" && -n "$ARCH" ]] || { echo "plataforma/arquitectura no reconocida (usa --os/--arch)" >&2; exit 2; }

# The name the SDK looks for (mirrors platform_binary_name()).
if [[ "$OS" == "macos" ]]; then
    NAME="b4n1notary-macos-$([[ "$ARCH" == arm64 ]] && echo arm64 || echo x64)"
elif [[ "$OS" == "windows" ]]; then
    NAME="b4n1notary-windows-$ARCH.exe"
else
    NAME="b4n1notary-$OS-$ARCH"
fi

# A bundled binary that cannot run on the build host is a lie. b4n1-notary has
# no `--version`; `--help` proves it executes.
if ! "$BINARY" --help >/dev/null 2>&1; then
    echo "el binario '$BINARY' no ejecuta en esta maquina: no se empaqueta a ciegas" >&2
    exit 3
fi

mkdir -p "$PKG"
cp "$BINARY" "$PKG/$NAME"
chmod 755 "$PKG/$NAME"
echo "empaquetado: python/b4n1notary/bin/$NAME ($(du -h "$PKG/$NAME" | cut -f1))"
