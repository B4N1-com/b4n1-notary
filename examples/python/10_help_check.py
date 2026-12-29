"""b4n1-notary example 10: help check."""
import subprocess
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
r = subprocess.run([BIN, "--help"], capture_output=True, text=True)
out = (r.stdout or r.stderr).strip()
assert "stamp" in out
print("help contains 'stamp': yes")
print("OK")
