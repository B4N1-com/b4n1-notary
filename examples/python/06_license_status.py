"""b4n1-notary example 6: license status."""
import subprocess
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
r = subprocess.run([BIN, "license", "status"], capture_output=True, text=True)
print("license status:", (r.stdout or r.stderr).strip()[:120])
print("OK")
