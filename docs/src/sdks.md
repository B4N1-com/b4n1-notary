# SDKs

Seven thin wrappers expose the same verbs. None of them reimplements the
engine: each one resolves the binary and runs it, so behaviour cannot drift
between languages.

| Language | Entry point | Package / registry | Test |
|---|---|---|---|
| Python | `b4n1notary.NotaryClient` | `b4n1-notary` (PyPI) | `tests/test_sdk.py` |
| JavaScript | `NotaryClient` in `index.js` | `b4n1-notary` (npm) | `test/index.test.js` |
| Java | `com.b4n1.notary.NotaryClient` | `com.b4n1:b4n1-notary` (Maven Central — not published yet) | `NotaryTest` |
| C# | `B4n1.Notary.NotaryClient` | `B4n1.Notary` (NuGet) | `tests/Program.cs` |
| Ruby | `B4N1Notary::Client` | `b4n1-notary` (RubyGems) | `test/test_sdk.rb` |
| PHP | `B4N1\Notary\Client` | `b4n1/b4n1-notary` (Packagist) | `test/run.php` |
| Go | `b4n1notary.Client` | `github.com/B4N1-com/b4n1-notary/sdks/go` | `b4n1notary_test.go` |

## Engine resolution

The SDK packages ship no binary. Resolution order is:

1. `B4N1_NOTARY_BIN` (legacy alias `B4N1NOTARY_BIN_PATH`) — exact offline
   override; an invalid path fails loud.
2. The `b4n1notary-<platform>` asset of the versioned GitHub release
   `v<version>` matching the SDK version, plus its `SHA256SUMS` sidecar,
   verified by SHA-256 and cached under
   `<cache>/b4n1/b4n1-notary/<version>/<platform>/`.
3. No bundled `bin/` directory and no `PATH` guessing.

## Release standard (Ronda 4)

- **S10d release pairing**: `Cargo.toml` is the version source of truth; all
  seven SDK manifests/resolvers and the public mirror tags (`v<version>` and
  `sdks/go/v<version>`) must carry the same version.
- **S10k licences**: the wrappers are BUSL-1.1, each package declares that
  licence and includes `LICENSE`, `EULA.txt` and `THIRD-PARTY-NOTICES.txt`.
  `scripts/sync-public.sh` never copies the private proprietary LICENSE into
  the public mirror.
- **Auto-update**: only versioned, immutable releases are consumed; there is no
  mutable `latest` tag and an already-published version is never overwritten.

## What each suite proves

1. `stamp` writes exactly one proof for a fresh tree.
2. `verify` accepts that proof.
3. `verify` rejects the same proof after one byte changes.
4. `history` lists the proof.
5. `license status --json` reports the community entitlement.

All five run offline against the real binary.
