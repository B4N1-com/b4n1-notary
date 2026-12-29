'use strict';
const { execFileSync } = require('child_process');
const BIN = process.env.B4N1NOTARY_BIN || '/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary';
const out = execFileSync(BIN, ['--version'], { encoding: 'utf8' });
console.log('version:', out.trim());
console.assert(out.trim().length > 0);
console.log('OK');
