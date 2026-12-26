# b4n1-notary — JavaScript SDK

Authorship integrity and sealing: one Merkle root over a project, a portable
proof file, optional Bitcoin-anchored receipts.

The engine is downloaded once, verified by SHA-256 and cached — no compiler needed.

```bash
npm install b4n1-notary
```

```js
const { NotaryClient } = require("b4n1-notary");

const client = new NotaryClient();
const sealed = client.stamp("/path/to/project", "team");
console.log(sealed.ok, sealed.stdout);
console.log(client.history("/path/to/project").stdout);
```

| Method | Engine verb |
|---|---|
| `stamp(path, identity)` | `stamp` |
| `verify(path, proof)` | `verify` |
| `verifyOts(path, proof, { checkCalendar, header })` | `verify-ots` |
| `history(path)` | `history` |
| `license(action, key, json)` | `license` |

Resolution order: `B4N1_NOTARY_BIN` (or `B4N1NOTARY_BIN_PATH`), then the engine
asset of the GitHub release for this version, verified against its `SHA256SUMS`
and cached under `XDG_CACHE_HOME/b4n1/b4n1-notary/<version>/<platform>/`.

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
node test/index.test.js
```

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
