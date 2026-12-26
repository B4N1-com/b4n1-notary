# b4n1-notary — Python SDK

Authorship integrity and sealing: seal a project into one Merkle root, then
verify it later with a portable proof file.

The engine is fetched from the versioned GitHub release, verified by SHA-256
and cached on first use — nothing to compile.

```bash
pip install b4n1-notary
```

```python
from b4n1notary import NotaryClient

client = NotaryClient()
client.stamp("/path/to/project", identity="team")
proof = client.history("/path/to/project").stdout
print(proof)
print(client.verify("/path/to/project", "/path/to/project/.b4n1/proofs/<id>.b4n1-proof").ok)
```

| Method | Engine verb |
|---|---|
| `stamp(path, identity=None)` | `stamp` |
| `verify(path, proof)` | `verify` |
| `verify_ots(path, proof, check_calendar=False, header=None)` | `verify-ots` |
| `history(path)` | `history` |
| `license(action=None, key=None, json=False)` | `license` |

Resolution order: `B4N1_NOTARY_BIN` (or legacy `B4N1NOTARY_BIN_PATH`), then
the `b4n1notary-<platform>` asset of the `v<version>` release, verified against
its `SHA256SUMS` and cached under
`<cache>/b4n1/b4n1-notary/<version>/<platform>/`.

CLI: `python -m b4n1notary stamp --path .`

## Post-quantum posture

Receipts are signed with a **hybrid** key: Ed25519 **and** ML-DSA (FIPS 204,
ML-DSA-65). Verification requires **both** signatures, so breaking one scheme
alone does not open a seal. The wire version takes a **minor bump** because an
ML-DSA signature is much longer than an Ed25519 one: a client parsing receipts
must accept the longer field. A Merkle root can also be broadcast to
independent witnesses over the sealed b4n1-net transport (`N of M witnesses
attested`), with the Bitcoin anchor as the belt.

## Test

```bash
PYTHONPATH=. python3 -m unittest discover -s tests
```

Offline; five checks against the real binary.

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
