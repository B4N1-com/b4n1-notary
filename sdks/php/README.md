# b4n1-notary — PHP SDK

Authorship integrity and sealing: one Merkle root over a project, a portable
proof file, optional Bitcoin-anchored receipts.

```bash
composer require b4n1/b4n1-notary
```

```php
use B4N1\Notary\Client;

$client = new Client();
$sealed = $client->stamp('/path/to/project', 'team');
echo $sealed['ok'] ? "sealed\n" : $sealed['stderr'];
echo $client->history('/path/to/project')['stdout'];
```

| Method | Engine verb |
|---|---|
| `stamp(path, identity)` | `stamp` |
| `verify(path, proof)` | `verify` |
| `verifyOts(path, proof, checkCalendar, header)` | `verify-ots` |
| `history(path)` | `history` |
| `license(action, key, json)` | `license` |

Resolution order: `B4N1_NOTARY_BIN` (or `B4N1NOTARY_BIN_PATH`), then the engine
asset of the GitHub release for this version, verified against its `SHA256SUMS`
and cached under `XDG_CACHE_HOME/b4n1/b4n1-notary/<version>/<platform>/`.

## Test

```bash
php test/run.php
```

## License

Business Source License 1.1 (BUSL-1.1). See `LICENSE`. Binaries ship with
`EULA.txt`; third-party notices are in `THIRD-PARTY-NOTICES.txt`.
