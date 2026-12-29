/**
 * b4n1-notary: seal a directory and read the Merkle root back.
 *
 * Offline: the stamp is the local Merkle root. The OpenTimestamps receipt is
 * written next to it, and the Bitcoin anchor is what `verify-ots` reports later
 * (a pending receipt is not an anchor, and this example does not claim one).
 */

"use strict";

const fs = require("node:fs");
const os = require("node:os");
const path = require("node:path");

const { NotaryClient, SDK_VERSION } = require(path.join(__dirname, "../../sdks/node"));

const root = fs.mkdtempSync(path.join(os.tmpdir(), "b4n1-notary-node-"));
fs.writeFileSync(path.join(root, "note.txt"), "sealed by the node example\n");

const client = new NotaryClient();
const result = client.stamp(root);

if (result.exitCode !== 0) throw new Error(`stamp failed: ${result.stderr || result.stdout}`);

const merkle = /Merkle root: ([0-9a-f]{64})/.exec(result.stdout);
if (!merkle) throw new Error(`no Merkle root in: ${result.stdout}`);

console.log("b4n1-notary", SDK_VERSION, "sealed 1 file, root", merkle[1].slice(0, 16) + "…");
