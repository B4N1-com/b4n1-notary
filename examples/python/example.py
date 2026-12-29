"""b4n1-notary: seal one directory and read the Merkle root. Offline."""

import os
import tempfile

from b4n1notary import NotaryClient

root = tempfile.mkdtemp(prefix="b4n1notary-example-")
with open(os.path.join(root, "document.txt"), "w", encoding="utf-8") as handle:
    handle.write("b4n1-notary example\n")

result = NotaryClient().stamp(root)
assert result.exit_code == 0, result.stderr
assert "Merkle root:" in result.stdout, result.stdout

print("b4n1-notary stamp OK")
