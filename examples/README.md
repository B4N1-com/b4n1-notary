# Examples

Runnable, offline, no setup beyond the binary.

## Seal and verify a directory

```bash
tmp="$(mktemp -d)"
echo "deliverable" > "$tmp/report.txt"

b4n1-notary stamp  --path "$tmp" --identity "demo"
b4n1-notary verify --path "$tmp" --proof "$tmp"/.b4n1/proofs/*.b4n1-proof
```

Expected: `✅ VERIFIED: Content matches authorship seal.`

## Prove that a file changed

```bash
echo "edited" > "$tmp/report.txt"
b4n1-notary verify --path "$tmp" --proof "$tmp"/.b4n1/proofs/*.b4n1-proof
```

Expected: a non-zero exit code naming the mismatch — the seal is evidence, so
it must fail when the content does.

## From Python

```python
from b4n1notary import NotaryClient

client = NotaryClient()
client.stamp("/path/to/project", identity="demo")
print(client.history("/path/to/project").stdout)
```
