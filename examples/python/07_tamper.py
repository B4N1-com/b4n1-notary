"""b4n1-notary example 7: tampering is detected."""
import subprocess, tempfile, os
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
d = tempfile.mkdtemp()
p = os.path.join(d, "a.txt")
with open(p, "w") as f:
    f.write("hello")
subprocess.run([BIN, "stamp", "--path", d], capture_output=True, text=True)
with open(p, "w") as f:
    f.write("tampered")
import glob as _g
proof = _g.glob(os.path.join(d, ".b4n1", "proofs", "*.b4n1-proof"))[0]
r = subprocess.run([BIN, "verify", "--path", d, "--proof", proof], capture_output=True, text=True)
print("tamper exit (expect !=0):", r.returncode)
assert r.returncode != 0
print("OK")
