# b4n1-notary — .NET SDK

Authorship integrity and sealing: one Merkle root over a project, a portable
proof file, optional Bitcoin-anchored receipts.

```bash
dotnet add package B4n1.Notary
```

```csharp
using B4n1.Notary;

var client = new NotaryClient();
var sealed = client.Stamp("/path/to/project", "team");
Console.WriteLine($"{sealed.Ok} {sealed.Stdout}");
```

| Method | Engine verb |
|---|---|
| `Stamp(path, identity)` | `stamp` |
| `Verify(path, proof)` | `verify` |
| `VerifyOts(path, proof, checkCalendar, header)` | `verify-ots` |
| `History(path)` | `history` |
| `License(action, key, json)` | `license` |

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
dotnet run --project tests
```

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
