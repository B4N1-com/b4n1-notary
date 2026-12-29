"""b4n1-notary example 4: verify a stamped directory."""
import subprocess, tempfile, os
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
d = tempfile.mkdtemp()
with open(os.path.join(d, "a.txt"), "w") as f:
    f.write("hello")
subprocess.run([BIN, "stamp", "--path", d], capture_output=True, text=True)
import glob as _g
proof = _g.glob(os.path.join(d, ".b4n1", "proofs", "*.b4n1-proof"))[0]
r = subprocess.run([BIN, "verify", "--path", d, "--proof", proof], capture_output=True, text=True)
print("verify exit:", r.returncode)
print((r.stdout or r.stderr).strip()[:120])
print("OK")
