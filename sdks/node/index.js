"use strict";
/**
 * b4n1-notary SDK — authorship integrity and sealing.
 *
 * Thin Node wrapper around the b4n1-notary binary. The package ships no
 * engine: the matching per-platform asset is fetched from the versioned
 * GitHub release, verified by SHA-256 and cached (one binary, N wrappers).
 *
 * Override: B4N1_NOTARY_BIN=/path/to/b4n1-notary (legacy B4N1NOTARY_BIN_PATH)
 */

const { spawnSync } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

const SDK_VERSION = "0.2.5";

const PLATFORM_BINARIES = {
  "linux-x64": "b4n1notary-linux-amd64",
  "linux-arm64": "b4n1notary-linux-arm64",
  "linux-ia32": "b4n1notary-linux-ia32",
  "darwin-x64": "b4n1notary-macos-x64",
  "darwin-arm64": "b4n1notary-macos-arm64",
  "win32-x64": "b4n1notary-windows-amd64.exe",
  "win32-ia32": "b4n1notary-windows-ia32.exe",
};

function platformBinaryName() {
  return PLATFORM_BINARIES[`${process.platform}-${process.arch}`] || null;
}

function isExecutable(file) {
  try {
    fs.accessSync(file, fs.constants.X_OK);
    return true;
  } catch (_) {
    return false;
  }
}

function getNotaryBinary() {
  // Sin motor empotrado: se resuelve del release del crate y se cachea (el
  // paquete es el SDK, no el binario). El resolver aplica el contrato completo:
  // B4N1_NOTARY_BIN (o el alias legacy) gana siempre; sin bin/ ni PATH.
  const __resolver = path.join(__dirname, "lib", "resolver.js");
  {
    const { execFileSync } = require("node:child_process");
    const script =
      `require(${JSON.stringify(__resolver)}).resolve()` +
      `.then((p) => process.stdout.write(p))` +
      `.catch((e) => { process.stderr.write(String(e.message || e)); process.exit(1); });`;
    try {
      return execFileSync(process.execPath, ["-e", script], { encoding: "utf8" }).trim();
    } catch (e) {
      throw new Error(String((e.stderr || e.message || e)).trim());
    }
  }
}

class NotaryClient {
  constructor(binaryPath) {
    this.binary = binaryPath || getNotaryBinary();
    if (!this.binary) {
      throw new Error(
        "b4n1-notary binary not found. Set B4N1_NOTARY_BIN or allow the release resolver to fetch the engine."
      );
    }
  }

  _run(args, timeoutMs = 120000) {
    const result = spawnSync(this.binary, args, {
      encoding: "utf8",
      timeout: timeoutMs,
    });
    return {
      exitCode: result.status === null ? -1 : result.status,
      stdout: result.stdout || "",
      stderr: result.stderr || "",
      ok: result.status === 0,
    };
  }

  stamp(projectPath = ".", identity = null) {
    const args = ["stamp", "--path", projectPath];
    if (identity) args.push("--identity", identity);
    return this._run(args);
  }

  verify(projectPath, proofPath) {
    return this._run(["verify", "--path", projectPath, "--proof", proofPath]);
  }

  verifyOts(projectPath, proofPath, opts = {}) {
    const args = ["verify-ots", "--path", projectPath, "--proof", proofPath];
    if (opts.checkCalendar) args.push("--check-calendar");
    if (opts.header) args.push("--header", opts.header);
    return this._run(args);
  }

  history(projectPath = ".") {
    return this._run(["history", "--path", projectPath]);
  }

  license(action = null, key = null, json = false) {
    const args = ["license"];
    if (action) args.push(action);
    if (key) args.push(key);
    if (json) args.push("--json");
    return this._run(args);
  }
}

module.exports = {
  SDK_VERSION,
  NotaryClient,
  getNotaryBinary,
  platformBinaryName,
};
