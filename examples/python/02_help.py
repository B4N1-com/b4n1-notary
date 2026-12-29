"""b4n1-notary example 2: help."""
import subprocess
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
r = subprocess.run([BIN, "--help"], capture_output=True, text=True)
print("help lines:", len((r.stdout or r.stderr).splitlines()))
print("OK")
