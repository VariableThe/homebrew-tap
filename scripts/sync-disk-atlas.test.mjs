import test from 'node:test';
import assert from 'node:assert/strict';
import { caskFor, tapUpdate, versionedArchive } from './sync-disk-atlas.mjs';

const digest = '1'.repeat(64);
function release(tag = 'v0.4.5') {
  return { tag_name: tag, draft: false, prerelease: false, immutable: true, assets: [{
    name: 'Disk-Atlas-macos-arm64.zip', digest: 'sha256:' + digest, state: 'uploaded', size: 5000,
    browser_download_url: 'https://github.com/VariableThe/disk-atlas/releases/download/' + tag + '/Disk-Atlas-macos-arm64.zip',
  }] };
}
test('select a stable, immutable tagged ARM asset without trusting release ordering', () => {
  assert.equal(versionedArchive([[]]), null);
  assert.equal(versionedArchive([[release(), release('v0.4.10'), {...release('v0.5.0'), draft:true}]]).tag, 'v0.4.10');
  assert.equal(versionedArchive([[{...release('v9.0.0-rc.1'), prerelease:true},release()]]).digest, digest);
  for (const value of [{immutable:false}, {assets:[]}, {assets:[{...release().assets[0],digest:undefined}]},
    {assets:[{...release().assets[0],browser_download_url:'https://github.com/VariableThe/disk-atlas/actions/artifacts/1'}]}]) {
    assert.throws(() => versionedArchive([[{...release(),...value}]]));
  }
});
test('cask bumps are monotonic, idempotent and do not replace hand edits', () => {
  const item = versionedArchive([release()]);
  const source = tapUpdate(null,item);
  assert.equal(source,caskFor(item.tag,digest));
  assert.match(source,/depends_on arch: :arm64/);
  assert.match(source,/app "Disk Atlas.app"/);
  assert.ok(source.includes('run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Disk Atlas.app"]'));
  assert.doesNotMatch(source,/zap|system_command/);
  assert.equal(tapUpdate(source,item),null);
  assert.equal(tapUpdate(caskFor('v0.4.10',digest),item),null);
  assert.throws(()=>tapUpdate(source,{...item,digest:'2'.repeat(64)}));
  assert.throws(()=>tapUpdate(source.replace('Read-only disk usage explorer','Manual wording'),item));
  assert.throws(()=>caskFor('v0.4.5\n',digest));
  assert.throws(()=>caskFor(item.tag,digest+'\n'));
});
