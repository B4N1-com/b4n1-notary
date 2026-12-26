# b4n1-notary — Ruby SDK

Authorship integrity and sealing: one Merkle root over a project, a portable
proof file, optional Bitcoin-anchored receipts.

```bash
gem install b4n1-notary
```

```ruby
require "b4n1notary"

client = B4N1Notary::Client.new
sealed = client.stamp("/path/to/project", identity: "team")
puts sealed.ok?
puts client.history("/path/to/project").stdout
```

| Method | Engine verb |
|---|---|
| `stamp(path, identity:)` | `stamp` |
| `verify(path, proof)` | `verify` |
| `verify_ots(path, proof, check_calendar:, header:)` | `verify-ots` |
| `history(path)` | `history` |
| `license(action, key:, json:)` | `license` |

Resolution order: `B4N1_NOTARY_BIN` (or legacy `B4N1NOTARY_BIN_PATH`), then
the `b4n1notary-<platform>` asset of the `v<version>` release, verified against
its `SHA256SUMS` and cached under
`<cache>/b4n1/b4n1-notary/<version>/<platform>/`.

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
ruby test/test_sdk.rb
```

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
