import { appendFileSync, lstatSync, readFileSync, writeFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

const origin = 'https://github.com/VariableThe/disk-atlas';
const archive = 'Disk-Atlas-macos-arm64.zip';
const tagPattern = /^v(?:0|[1-9]\d{0,7})\.(?:0|[1-9]\d{0,7})\.(?:0|[1-9]\d{0,7})$/;
const digestPattern = /^[a-f0-9]{64}$/;
function tuple(tag) {
  if (typeof tag !== 'string' || /[\r\n]/.test(tag) || !tagPattern.test(tag)) throw Error('Invalid Disk Atlas release tag.');
  return tag.slice(1).split('.').map(Number);
}
function order(a, b) {
  const x = tuple(a), y = tuple(b);
  for (let i = 0; i < x.length; i++) if (x[i] !== y[i]) return x[i] - y[i];
  return 0;
}
export function versionedArchive(releases) {
  if (!Array.isArray(releases)) throw Error('Expected the GitHub release listing.');
  const stable = releases.flat().filter(r => r.draft === false && r.prerelease === false &&
    typeof r.tag_name === 'string' && !/[\r\n]/.test(r.tag_name) && tagPattern.test(r.tag_name));
  stable.sort((left, right) => order(right.tag_name, left.tag_name));
  if (!stable.length) return null;
  const release = stable[0], tag = release.tag_name;
  const url = origin + '/releases/download/' + tag + '/' + archive;
  const assets = release.assets?.filter(item => item.name === archive) ?? [];
  const asset = assets[0];
  if (release.immutable !== true || assets.length !== 1 || asset.state !== 'uploaded' ||
      asset.browser_download_url !== url || !(Number.isSafeInteger(asset.size) && asset.size > 0 && asset.size <= 314572800) ||
      typeof asset.digest !== 'string' || !asset.digest.startsWith('sha256:') || (asset.digest.length !== 71 || !digestPattern.test(asset.digest.slice(7)))) {
    throw Error('The latest Disk Atlas release does not provide the required immutable ARM archive and digest.');
  }
  return { tag, version: tag.slice(1), digest: asset.digest.slice(7), url };
}

export function caskFor(tag, digest) {
  tuple(tag);
  if (typeof digest !== 'string' || /[\r\n]/.test(digest) || !digestPattern.test(digest)) throw Error('Invalid archive digest.');
  return [
    'cask "disk-atlas" do',
    '  version "' + tag.slice(1) + '"',
    '  sha256 "' + digest + '"',
    '',
    '  url "' + origin + '/releases/download/v#{version}/' + archive + '"',
    '  name "Disk Atlas"',
    '  desc "Read-only disk usage explorer"',
    '  homepage "' + origin + '"',
    '',
    '  depends_on macos: :sequoia',
    '  depends_on arch: :arm64',
    '',
    '  app "Disk Atlas.app"',
    '',
    '  # The app is not notarized; without this macOS reports it as damaged.',
    '  postflight_steps do',
    '    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Disk Atlas.app"]',
    '  end',
    'end',
    '',
  ].join('\n');
}
export function tapUpdate(existing, target) {
  const candidate = caskFor(target.tag, target.digest);
  if (existing === null) return candidate;
  const previous = /^  version "(.*?)"$/m.exec(existing)?.[1];
  const digest = /^  sha256 "(.*?)"$/m.exec(existing)?.[1];
  if (!previous || !digest || existing !== caskFor('v' + previous, digest)) {
    throw Error('The cask has manual changes. Review a version bump without overwriting them.');
  }
  const change = order(target.tag, 'v' + previous);
  if (change < 0) return null;
  if (change > 0) return candidate;
  if (digest !== target.digest) throw Error('The same tap version already references a different archive.');
  return null;
}
function currentCask(path) {
  try {
    const file = lstatSync(path);
    if (!file.isFile() || file.size > 8192) throw Error('Unsafe disk-atlas.rb file.');
    return readFileSync(path, 'utf8');
  } catch (error) {
    if (error.code === 'ENOENT') return null;
    throw error;
  }
}
function main([plan, output]) {
  const item = versionedArchive(JSON.parse(readFileSync(plan, 'utf8')));
  if (!item) { console.log('No published stable Disk Atlas release.'); return; }
  const updated = tapUpdate(currentCask(output), item);
  if (!updated) { console.log('The same or a newer cask is already in the tap.'); return; }
  writeFileSync(output, updated);
  appendFileSync(process.env.GITHUB_OUTPUT, ['changed=true','tag=' + item.tag,'version=' + item.version,
    'digest=' + item.digest,'url=' + item.url,''].join('\n'));
}
if (process.argv[1] && pathToFileURL(process.argv[1]).href === import.meta.url) {
  try { main(process.argv.slice(2)); }
  catch (error) { console.error(error.message); process.exitCode = 1; }
}
