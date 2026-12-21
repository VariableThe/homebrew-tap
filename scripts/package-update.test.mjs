import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { current, latestStable, releaseTarget, update } from './package-update.mjs';

const packages = JSON.parse(readFileSync('packages.json', 'utf8'));
const digest = '1'.repeat(64);
function release(pkg, version, patch = {}) {
  const asset = template => {
    const name = template.replaceAll('{version}', version);
    return { name, state: 'uploaded', size: 5000, digest: 'sha256:' + digest,
      browser_download_url: `https://github.com/${pkg.repo}/releases/download/v${version}/${name}` };
  };
  return { tag_name: 'v' + version, draft: false, prerelease: false,
    assets: [pkg.asset, pkg.checksum].filter(Boolean).map(asset), ...patch };
}

test('every cask and formula in the tap is configured', () => {
  const files = ['Casks', 'Formula'].flatMap(dir => readdirSync(dir).map(file => `${dir}/${file}`)).sort();
  assert.deepEqual(Object.values(packages).map(pkg => pkg.file).sort(), files);
});
for (const [name, pkg] of Object.entries(packages)) {
  test(`${name}: an update changes only the version and SHA-256`, () => {
    const source = readFileSync(pkg.file, 'utf8');
    const now = current(source, pkg);
    const target = releaseTarget(release(pkg, '99.0.1'), pkg);
    const next = update(source, pkg, target);
    assert.deepEqual(current(next, pkg), { version: '99.0.1', digest });
    assert.equal(next.replaceAll('99.0.1', now.version).replace(digest, now.digest), source);
    const before = source.split('\n'), after = next.split('\n');
    assert.equal(after.filter((line, i) => line !== before[i]).length, 2);
    assert.equal(update(next, pkg, target), null);
    assert.equal(update(next, pkg, releaseTarget(release(pkg, '99.0.0'), pkg)), null);
    assert.throws(() => update(next, pkg, { ...target, digest: '2'.repeat(64) }), /changed after release/);
  });
}
test('drafts, prereleases and odd tags are ignored, and versions compare numerically', () => {
  const pkg = packages.dimmer;
  assert.equal(latestStable([[]]), null);
  assert.equal(latestStable([
    [release(pkg, '0.4.9'), release(pkg, '0.5.0', { draft: true })],
    [release(pkg, '0.4.10'), release(pkg, '0.6.0', { prerelease: true }), release(pkg, '1.0.0-rc.1'),
      release(pkg, '2.0.0\n'), release(pkg, '3.0.0', { tag_name: '3.0.0' }), release(pkg, '04.0.0')],
  ]).tag_name, 'v0.4.10');
});
test('missing, unfinished or misplaced assets are refused', () => {
  const pkg = packages.dimmer, good = release(pkg, '1.0.0'), [zip, sum] = good.assets;
  for (const assets of [[], [zip], [sum], [zip, zip, sum], [{ ...zip, state: 'new' }, sum],
    [{ ...zip, digest: null }, sum], [{ ...zip, digest: 'sha256:bad' }, sum], [{ ...zip, size: 0 }, sum],
    [{ ...zip, browser_download_url: 'https://example.com/Dimmer.zip' }, sum]]) {
    assert.throws(() => releaseTarget({ ...good, assets }, pkg));
  }
});
