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

## Test

```bash
node test/index.test.js
```

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
