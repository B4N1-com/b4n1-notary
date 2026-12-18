"""Binary resolution for the b4n1-notary SDK.

The wheel ships no engine: the matching per-platform asset is fetched from the
versioned GitHub release (`v<version>` + `SHA256SUMS`), verified by SHA-256 and
cached. Overrides:

    B4N1_NOTARY_BIN=/path/to/b4n1-notary       exact binary, wins always
    B4N1NOTARY_BIN_PATH=/path/to/b4n1-notary   legacy alias, still accepted
    B4N1NOTARY_BINARY=/path/to/b4n1-notary     older alias
"""

import os
import subprocess
from typing import Optional


def _from_release():
    """Descarga/cachea el motor desde el release (entrega sin binario, §10m)."""
    try:
        from . import __version__ as _v
        from ._resolve import resolve
        return resolve(_v)
    except Exception:
        return None


def get_b4n1notary_binary() -> Optional[str]:
    """Resolve the b4n1-notary binary path.

    Order: explicit override (`B4N1_NOTARY_BIN` or legacy alias), then the
    engine asset of the versioned GitHub release, verified against its
    `SHA256SUMS` and cached. There is no bundled `bin/` and no PATH guessing.
    """
    for var in ("B4N1_NOTARY_BIN", "B4N1NOTARY_BIN_PATH", "B4N1NOTARY_BINARY"):
        exact = os.environ.get(var)
        if exact:
            if os.path.isfile(exact) and os.access(exact, os.X_OK):
                return exact
            raise RuntimeError(
                f"notary-binary-not-found: {var}={exact} no existe o no es "
                "ejecutable (la variable es la puerta offline y no cae a otra ruta)"
            )

    resolved = _from_release()
    if resolved and os.path.isfile(resolved) and os.access(resolved, os.X_OK):
        return resolved
    return None


def run(*args, **kwargs):
    """Run the b4n1-notary binary. Raises RuntimeError when unresolvable."""
    binary = get_b4n1notary_binary()
    if not binary:
        raise RuntimeError(
            "b4n1-notary binary not found. Set B4N1_NOTARY_BIN or install "
            "the binary (see the manual in `b4n1-notary docs`)."
        )
    kwargs.setdefault("capture_output", True)
    kwargs.setdefault("text", True)
    return subprocess.run([binary] + list(args), **kwargs)
