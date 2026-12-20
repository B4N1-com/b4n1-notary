# Examples — b4n1-notary

Runnable examples that use the published Python SDK. Every example runs with
no compiler and ships a live verification script.

## Delivery Seal

[`delivery-seal/`](delivery-seal/) seals a delivery folder with the Python SDK,
verifies it on a client box, catches one changed byte, a removed file and an
added file (exit code 10), shows the second seal is a skip, and benchmarks a
200-file tree.

```bash
cd delivery-seal
pip install b4n1-notary==0.2.5
python delivery_seal.py
bash verify.sh
```

See [`delivery-seal/README.md`](delivery-seal/README.md) for the full
commands.
