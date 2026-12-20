#!/usr/bin/env python3
"""Delivery Seal: prove what you delivered, and catch any change later.

Uses the published b4n1-notary Python SDK (0.2.5). The SDK fetches the
precompiled engine from the versioned GitHub release, verifies its SHA-256 and
caches it, so the example runs with no compiler and no manual setup:

  1. Seal a small delivery folder with `stamp` (identity = delivery-team).
  2. Verify the sealed delivery: VERIFIED.
  3. Unknown to us, one byte changes in transit -> TAMPERED (exit 10).
  4. A file is removed -> TAMPERED (exit 10); a file is added -> TAMPERED.
  5. Sealing the unchanged tree again is a skip (one proof, same root).
  6. `history` lists the proof that was written.
  7. Benchmark: seal a 200-file tree, then time repeated verification.
"""

from __future__ import annotations

import argparse
import json
import shutil
import tempfile
import time
from pathlib import Path

from b4n1notary import NotaryClient, SDK_VERSION

IDENTITY = "delivery-team"


def write_tree(root: Path, files: dict) -> int:
    total = 0
    for rel, content in files.items():
        path = root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        data = content.encode("utf-8")
        path.write_bytes(data)
        total += len(data)
    return total


def delivery_files() -> dict:
    return {
        "invoice-2026-12.txt": "Invoice 2026-12\nClient: Acme Production\nAmount: 4200 EUR\n",
        "manifest.txt": "delivery 2026-12-20\nitems: 3\n",
        "docs/readme.md": "# Delivery 2026-12\n\nUnpack and run the app.\n",
        "bin/app.txt": "#!/bin/sh\necho 'demo app v1.0'\n",
    }


def proof_json(proof_path: Path) -> dict:
    return json.loads(proof_path.read_text(encoding="utf-8"))


def find_proofs(root: Path) -> list:
    return sorted((root / ".b4n1" / "proofs").glob("*.b4n1-proof"))


def run(work: Path, bench_files: int, bench_repeats: int) -> dict:
    client = NotaryClient()

    # 1. Seal the delivery.
    src = work / "release"
    written_bytes = write_tree(src, delivery_files())
    t0 = time.perf_counter()
    stamped = client.stamp(str(src), identity=IDENTITY)
    stamp_seconds = round(time.perf_counter() - t0, 3)
    proofs = find_proofs(src)
    proof_path = proofs[0] if proofs else None
    proof = proof_json(proof_path) if proof_path else {}

    # 2. Verify in place.
    verified = client.verify(str(src), str(proof_path)) if proof_path else None

    # 3. A client receives the folder and the proof file, without .b4n1/.
    client_box = work / "client"
    shutil.copytree(src, client_box / "delivery", ignore=shutil.ignore_patterns(".b4n1"))
    client_proof = client_box / "delivery.b4n1-proof"
    shutil.copy2(proof_path, client_proof)
    client_ok = client.verify(str(client_box / "delivery"), str(client_proof))

    # 3a. One byte changes in one delivered file.
    invoice = client_box / "delivery" / "invoice-2026-12.txt"
    invoice.write_text(invoice.read_text(encoding="utf-8") + "extra line\n", encoding="utf-8")
    tampered_byte = client.verify(str(client_box / "delivery"), str(client_proof))
    shutil.copy2(src / "invoice-2026-12.txt", invoice)

    # 3b. A file is removed.
    report = client_box / "delivery" / "manifest.txt"
    saved = report.read_bytes()
    report.unlink()
    tampered_removed = client.verify(str(client_box / "delivery"), str(client_proof))
    report.write_bytes(saved)

    # 3c. A file is added.
    extra = client_box / "delivery" / "extra.txt"
    extra.write_text("not part of the delivery\n", encoding="utf-8")
    tampered_added = client.verify(str(client_box / "delivery"), str(client_proof))
    extra.unlink()

    # 4. Sealing the unchanged tree again must skip and keep one proof.
    restamp = client.stamp(str(src), identity=IDENTITY)
    proofs_after_restamp = len(find_proofs(src))

    # 5. History lists the proof.
    history = client.history(str(src))

    # 6. Benchmark: seal a larger tree, then verify repeatedly.
    bench = {}
    if bench_files > 0:
        bench_root = work / "bench" / "tree"
        files = {
            "file-%03d.txt" % i: ("deliverable %d\n" % i) * 20 for i in range(bench_files)
        }
        bench_bytes = write_tree(bench_root, files)
        t0 = time.perf_counter()
        bench_stamp = client.stamp(str(bench_root), identity="bench")
        bench_stamp_seconds = time.perf_counter() - t0
        bench_proofs = find_proofs(bench_root)
        bench_proof = bench_proofs[0] if bench_proofs else None
        t0 = time.perf_counter()
        bench_verify = (
            client.verify(str(bench_root), str(bench_proof))
            if bench_proof
            else None
        )
        bench_verify_seconds = time.perf_counter() - t0
        repeats_ok = 0
        t0 = time.perf_counter()
        for _ in range(bench_repeats):
            r = client.verify(str(bench_root), str(bench_proof))
            if r.exit_code == 0:
                repeats_ok += 1
        repeats_seconds = time.perf_counter() - t0
        bench = {
            "files": bench_files,
            "bytes": bench_bytes,
            "stamp_exit": bench_stamp.exit_code,
            "stamp_seconds": round(bench_stamp_seconds, 3),
            "verify_exit": bench_verify.exit_code if bench_verify else None,
            "verify_seconds": round(bench_verify_seconds, 3),
            "repeats": bench_repeats,
            "repeats_ok": repeats_ok,
            "repeats_seconds": round(repeats_seconds, 3),
            "verify_per_second": round(bench_repeats / repeats_seconds, 1)
            if repeats_seconds > 0
            else 0.0,
        }

    summary = {
        "sdk_version": SDK_VERSION,
        "identity": IDENTITY,
        "delivery_files": len(delivery_files()),
        "delivery_bytes": written_bytes,
        "stamp_exit": stamped.exit_code,
        "stamp_seconds": stamp_seconds,
        "proof_file": proof_path.name if proof_path else "",
        "proof_keys": sorted(proof.keys()),
        "project_hash": proof.get("project_hash", ""),
        "proof_status": proof.get("status", ""),
        "has_ots_receipt": bool(proof.get("ots_receipt_b64")),
        "verify_exit": verified.exit_code if verified else None,
        "verify_stdout": verified.stdout.strip() if verified else "",
        "client_verify_exit": client_ok.exit_code,
        "tampered_byte_exit": tampered_byte.exit_code,
        "tampered_byte_stdout": tampered_byte.stdout.strip(),
        "tampered_removed_exit": tampered_removed.exit_code,
        "tampered_added_exit": tampered_added.exit_code,
        "restamp_exit": restamp.exit_code,
        "restamp_skipped": "Skip: Project has not changed" in restamp.stdout,
        "proofs_after_restamp": proofs_after_restamp,
        "history_exit": history.exit_code,
        "history_lists_proof": (
            bool(proof_path) and proof_path.name in history.stdout
        ),
        "bench": bench,
    }
    print(json.dumps(summary, indent=2))
    ok = (
        stamped.exit_code == 0
        and len(proofs) == 1
        and len(proof.get("project_hash", "")) == 64
        and summary["verify_exit"] == 0
        and "VERIFIED" in summary["verify_stdout"]
        and summary["client_verify_exit"] == 0
        and summary["tampered_byte_exit"] == 10
        and "TAMPERED" in summary["tampered_byte_stdout"]
        and summary["tampered_removed_exit"] == 10
        and summary["tampered_added_exit"] == 10
        and summary["restamp_exit"] == 0
        and summary["restamp_skipped"]
        and summary["proofs_after_restamp"] == 1
        and summary["history_exit"] == 0
        and summary["history_lists_proof"]
        and (not bench or (bench["stamp_exit"] == 0 and bench["repeats_ok"] == bench_repeats))
    )
    return 0 if ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Delivery Seal notary demo")
    parser.add_argument("--bench-files", type=int, default=200)
    parser.add_argument("--bench-repeats", type=int, default=10)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="delivery-seal-") as tmp:
        return run(Path(tmp), args.bench_files, args.bench_repeats)


if __name__ == "__main__":
    raise SystemExit(main())
