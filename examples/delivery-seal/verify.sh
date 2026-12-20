#!/usr/bin/env bash
# Live verification of the Delivery Seal example and of every install command
# in the post. Installs b4n1-notary from PyPI in a clean venv, verifies the
# GitHub release asset against SHA256SUMS, runs the example twice (cold cache
# and warm cache) and asserts the measured results. Exit 0 only when all checks
# pass.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="$(mktemp -d /tmp/delivery-seal-verify.XXXXXX)"
NOTARY_VER=0.2.5
CACHE="$WORK/cache/notary"
export B4N1_NOTARY_CACHE_DIR="$CACHE"

cleanup() {
    rm -rf "$WORK"
}
trap cleanup EXIT
cd "$WORK"

echo "== 1. Install from PyPI (clean venv) =="
PY=python3
"$PY" -m venv .venv
. .venv/bin/activate
T0=$(date +%s%N)
pip install -q --disable-pip-version-check "b4n1-notary==$NOTARY_VER"
T1=$(date +%s%N)
INSTALL_SECONDS=$(awk -v a="$T0" -v b="$T1" 'BEGIN{printf "%.2f", (b-a)/1000000000}')
echo "METRIC install_seconds=$INSTALL_SECONDS"
pip list --format=freeze | grep -E '^b4n1-notary==' | sort

echo "== 2. Install the engine asset from GitHub release + verify SHA256SUMS =="
mkdir -p gh
base="https://github.com/B4N1-com/b4n1-notary/releases/download/v$NOTARY_VER"
asset="b4n1notary-linux-amd64"
curl -fsSL "$base/$asset" -o "gh/$asset"
curl -fsSL "$base/SHA256SUMS" -o gh/SHA256SUMS
(cd gh && grep "  $asset\$" SHA256SUMS > SHA256SUMS.asset && sha256sum -c SHA256SUMS.asset >/dev/null)
sum=$(sha256sum "gh/$asset" | awk '{print $1}')
size=$(stat -c%s "gh/$asset")
echo "METRIC github_asset=b4n1-notary@$NOTARY_VER name=$asset bytes=$size sha256=$sum verified=yes"

echo "== 3. Run delivery_seal.py (cold cache, engine downloaded on first use) =="
python "$HERE/delivery_seal.py" --bench-files 200 --bench-repeats 10 > cold.json
cat cold.json

echo "== 4. Run delivery_seal.py again (warm cache) =="
python "$HERE/delivery_seal.py" --bench-files 200 --bench-repeats 10 > warm.json
cat warm.json

echo "== 5. Assert measured results and print metrics =="
python - <<'PY'
import json

cold = json.load(open("cold.json"))
warm = json.load(open("warm.json"))
for label, run in (("cold", cold), ("warm", warm)):
    assert run["delivery_files"] == 4, (label, run)
    assert run["stamp_exit"] == 0, (label, run)
    assert len(run["project_hash"]) == 64, (label, run)
    assert run["proof_file"].endswith(".b4n1-proof"), (label, run)
    assert run["verify_exit"] == 0, (label, run)
    assert "VERIFIED" in run["verify_stdout"], (label, run)
    assert run["client_verify_exit"] == 0, (label, run)
    assert run["tampered_byte_exit"] == 10, (label, run)
    assert "TAMPERED" in run["tampered_byte_stdout"], (label, run)
    assert run["tampered_removed_exit"] == 10, (label, run)
    assert run["tampered_added_exit"] == 10, (label, run)
    assert run["restamp_exit"] == 0, (label, run)
    assert run["restamp_skipped"] is True, (label, run)
    assert run["proofs_after_restamp"] == 1, (label, run)
    assert run["history_exit"] == 0, (label, run)
    assert run["history_lists_proof"] is True, (label, run)
    b = run["bench"]
    assert b["files"] == 200 and b["stamp_exit"] == 0, (label, run)
    assert b["verify_exit"] == 0 and b["repeats_ok"] == b["repeats"], (label, run)
    assert b["verify_per_second"] > 0, (label, run)
    print(
        "METRIC run=%s sdk=%s proof_status=%s has_ots_receipt=%s "
        "verify_exit=%d tampered_byte_exit=%d tampered_removed_exit=%d "
        "tampered_added_exit=%d restamp_skipped=%s proofs_after_restamp=%d "
        "history_lists_proof=%s stamp_seconds=%s bench_files=%d "
        "bench_bytes=%d bench_stamp_seconds=%s bench_verify_seconds=%s "
        "bench_verify_per_second=%s"
        % (
            label,
            run["sdk_version"],
            run["proof_status"],
            str(run["has_ots_receipt"]).lower(),
            run["verify_exit"],
            run["tampered_byte_exit"],
            run["tampered_removed_exit"],
            run["tampered_added_exit"],
            str(run["restamp_skipped"]).lower(),
            run["proofs_after_restamp"],
            str(run["history_lists_proof"]).lower(),
            run["stamp_seconds"],
            b["files"],
            b["bytes"],
            b["stamp_seconds"],
            b["verify_seconds"],
            b["verify_per_second"],
        )
    )
PY

echo "== 6. Verify the cached engine downloaded by the SDK resolver =="
rel="b4n1/b4n1-notary/$NOTARY_VER/linux-amd64/b4n1notary-linux-amd64"
if [ -f "$CACHE/$rel" ]; then
    echo "METRIC resolver_cache=notary bytes=$(stat -c%s "$CACHE/$rel") present=yes"
else
    echo "METRIC resolver_cache=notary present=no"
    exit 1
fi
echo "ALL_CHECKS_PASSED"
