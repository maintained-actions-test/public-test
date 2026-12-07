const assert = require('assert');
const fs = require('fs');
const path = require('path');

const results = [];

function test(name, fn) {
  try {
    fn();
    results.push({ name, passed: true });
  } catch (err) {
    results.push({ name, passed: false, message: err.message });
  }
}

test('adds numbers', () => assert.strictEqual(1 + 1, 2));
test('compares strings', () => assert.strictEqual('hello', 'hello'));

const failures = results.filter(r => !r.passed).length;
const timestamp = new Date().toISOString().slice(0, 19);

const cases = results.map(r =>
  r.passed
    ? `    <testcase classname="sample" name="${r.name}" time="0"/>`
    : `    <testcase classname="sample" name="${r.name}" time="0">\n      <failure message="${r.message}"/>\n    </testcase>`
).join('\n');

const xml = `<?xml version="1.0" encoding="UTF-8"?>
<testsuites name="tests" tests="${results.length}" failures="${failures}" errors="0" time="0">
  <testsuite name="sample" tests="${results.length}" failures="${failures}" errors="0" skipped="0" timestamp="${timestamp}" time="0">
${cases}
  </testsuite>
</testsuites>
`;

fs.mkdirSync(path.join(__dirname, 'reports'), { recursive: true });
fs.writeFileSync(path.join(__dirname, 'reports', 'jest-junit.xml'), xml);

console.log(`Tests: ${results.length}, Failures: ${failures}`);
if (failures > 0) process.exit(1);
