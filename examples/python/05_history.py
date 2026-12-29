"""b4n1-notary example 5: history."""
import subprocess, tempfile, os
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
d = tempfile.mkdtemp()
with open(os.path.join(d, "a.txt"), "w") as f:
    f.write("hello")
subprocess.run([BIN, "stamp", "--path", d], capture_output=True, text=True)
r = subprocess.run([BIN, "history", "--path", d], capture_output=True, text=True)
print("history:", (r.stdout or r.stderr).strip()[:120])
print("OK")
