# OpenTimestamps anchoring

The Merkle root can be submitted to public OpenTimestamps calendars, which
aggregate it into a Bitcoin transaction. That receipt is what makes the seal
independent of us: verifying it does not require this tool's author.

```bash
# ask the calendars and inspect the receipt
b4n1-notary verify-ots --path . --proof <proof> --check-calendar

# carry the completed Bitcoin attestation into the proof (after the block exists)
b4n1-notary upgrade --proof <proof>

# verify against an externally trusted Bitcoin block header (airtight)
b4n1-notary verify-ots --path . --proof <proof> --header header.bin
```

`stamp` can only get a *promise*: the calendar accepts the commitment and the
Bitcoin block comes later. `upgrade` fetches what the calendar now holds and
splices it under the pending attestation, keeping both paths — the promise
stays visible and the anchor becomes verifiable. It refuses to write anything
if the calendar still answers with another promise.

Exit codes are typed: the command distinguishes a receipt that is present but
still pending (`11`) from one that is anchored (`0`), and from a proof with no
receipt at all (`12`). A network failure during `stamp` never blocks the local seal — it is
reported as `HashReady` with no receipt.
