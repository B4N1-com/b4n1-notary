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

## Test

```bash
PYTHONPATH=. python3 -m unittest discover -s tests
```

Offline; five checks against the real binary.

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
