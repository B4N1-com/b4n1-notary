# Delivery Seal — b4n1-notary example

Seal a delivery folder, verify it later, and catch any change in transit.

The example uses the published Python SDK (`b4n1-notary==0.2.6`) and the
precompiled engine it fetches from the versioned GitHub release (SHA-256
verified, then cached).

## What it does

1. Creates a 4-file delivery folder (`invoice`, `manifest`, `docs`, `bin`).
2. Seals it with `stamp` and identity `delivery-team`: one Merkle root and one
   `.b4n1-proof` file.
3. Verifies the seal in place: `VERIFIED`.
4. Copies the folder (without `.b4n1/`) and the proof to a "client box" and
   verifies there: `VERIFIED`.
5. Changes one byte in one delivered file: `TAMPERED`, exit code `10`.
6. Removes a delivered file: `TAMPERED`, exit `10`.
7. Adds a file to the delivery: `TAMPERED`, exit `10`.
8. Seals the unchanged tree again: `Skip: Project has not changed` and still
   one proof.
9. Lists the proof with `history`.
10. Benchmarks a 200-file tree: seal time, verify time and repeated verifies.

## Run

```bash
pip install b4n1-notary==0.2.6
python delivery_seal.py
```

The summary is JSON on stdout. Exit code 0 means all checks matched.

## Live verification

```bash
bash verify.sh
```

`verify.sh` installs the SDK from PyPI in a clean venv, downloads the
`b4n1notary-linux-amd64` release asset and checks `SHA256SUMS`, runs the
example twice (cold cache, then warm cache), and asserts every measured result.
It prints the exact numbers and ends with `ALL_CHECKS_PASSED`.

## Measured values

See the `METRIC` lines printed by `verify.sh`. The proof file contains
`version`, `project_hash`, `identity_hash`, `device_dna`, `timestamp_utc`,
`calendar_url`, `ots_receipt_b64` and `status`. The status is honest:
`HashReady` means no timestamp calendar was reached; `CalendarPending` means a
receipt was obtained and is awaiting the Bitcoin block.
