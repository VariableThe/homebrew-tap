// Works out whether a package has a newer stable release and edits its version
// and SHA-256. Makes no network requests.
import { appendFileSync, readFileSync, writeFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

const MAX_BYTES = 300 * 1024 * 1024;
const part = '(?:0|[1-9][0-9]{0,7})';
const versionPattern = new RegExp(`^${part}\\.${part}\\.${part}$`);

function isVersion(value) {
  return typeof value === 'string' && !/\s/.test(value) && versionPattern.test(value);
}
function isDigest(value) {
  return typeof value === 'string' && value.length === 64 && /^[0-9a-f]+$/.test(value);
}
export function compareVersions(a, b) {
  const x = a.split('.').map(Number), y = b.split('.').map(Number);
  for (let i = 0; i < 3; i++) if (x[i] !== y[i]) return x[i] - y[i];
  return 0;
}

// The newest published stable vX.Y.Z release, or null. Listing order is not trusted.
export function latestStable(releases) {
  return releases.flat()
    .filter(r => r.draft === false && r.prerelease === false &&
      typeof r.tag_name === 'string' && r.tag_name[0] === 'v' && isVersion(r.tag_name.slice(1)))
    .sort((a, b) => compareVersions(b.tag_name.slice(1), a.tag_name.slice(1)))[0] ?? null;
}

export function releaseTarget(release, pkg) {
  const version = release.tag_name.slice(1);
  const find = template => {
    const name = template.replaceAll('{version}', version);
    const url = `https://github.com/${pkg.repo}/releases/download/v${version}/${name}`;
    const matches = (release.assets ?? []).filter(asset => asset.name === name);
    if (matches.length !== 1 || matches[0].state !== 'uploaded' || matches[0].browser_download_url !== url) {
      throw new Error(`${pkg.repo} v${version} does not have a usable ${name}.`);
    }
    return { ...matches[0], url };
  };
  const archive = find(pkg.asset);
  const digest = String(archive.digest).replace(/^sha256:/, '');
  if (!isDigest(digest)) throw new Error(`${archive.name} has no SHA-256 digest on GitHub.`);
  if (!Number.isSafeInteger(archive.size) || archive.size <= 0 || archive.size > MAX_BYTES) {
    throw new Error(`${archive.name} has an unexpected size.`);
  }
  return { version, digest, url: archive.url, asset: archive.name,
    checksumUrl: pkg.checksum ? find(pkg.checksum).url : '' };
}

function only(text, pattern, what) {
  const matches = [...text.matchAll(pattern)];
  if (matches.length !== 1) throw new Error(`Expected exactly one ${what}, found ${matches.length}.`);
  return matches[0][1];
}
// Two-space indentation is the package itself; a formula's resources are nested deeper.
export function current(source, pkg) {
  const digest = only(source, /^  sha256 "([0-9a-f]{64})"$/gm, 'package SHA-256');
  const version = pkg.file.startsWith('Formula/')
    ? only(source, /^  url "[^"]*\/releases\/download\/v([^/"]+)\/[^"]*"$/gm, 'release URL')
    : only(source, /^  version "([^"]*)"$/gm, 'version');
  if (!isVersion(version)) throw new Error(`Unsupported current version ${version}.`);
  return { version, digest };
}

// The updated file, or null when the tap already has this release or a newer one.
export function update(source, pkg, target) {
  const now = current(source, pkg);
  const order = compareVersions(target.version, now.version);
  if (order < 0) return null;
  if (order === 0) {
    if (target.digest !== now.digest) throw new Error(`The published v${now.version} archive changed after release.`);
    return null;
  }
  const next = source.replace(`  sha256 "${now.digest}"`, `  sha256 "${target.digest}"`);
  return pkg.file.startsWith('Formula/')
    ? next.replace(/^  url "[^"]*"$/m, `  url "${target.url}"`)
    : next.replace(`  version "${now.version}"`, `  version "${target.version}"`);
}

function main([name, releasesFile]) {
  const packages = JSON.parse(readFileSync('packages.json', 'utf8'));
  if (!Object.hasOwn(packages, name)) throw new Error(`Unknown package ${name}.`);
  const pkg = packages[name];
  const source = readFileSync(pkg.file, 'utf8');
  const now = current(source, pkg);
  const release = latestStable(JSON.parse(readFileSync(releasesFile, 'utf8')));
  if (!release) throw new Error(`${pkg.repo} has no published stable release.`);
  const order = compareVersions(release.tag_name.slice(1), now.version);
  if (order < 0) {
    console.log(`The tap has ${name} ${now.version}, newer than ${release.tag_name}.`);
    return;
  }
  // Only a new version needs the checksum file.
  const target = releaseTarget(release, order === 0 ? { ...pkg, checksum: undefined } : pkg);
  const next = update(source, pkg, target);
  if (next === null) { console.log(`${name} ${now.version} is current.`); return; }
  writeFileSync(pkg.file, next);
  console.log(`${name}: ${now.version} -> ${target.version}`);
  if (process.env.GITHUB_OUTPUT) {
    appendFileSync(process.env.GITHUB_OUTPUT, ['changed=true', `file=${pkg.file}`, `repo=${pkg.repo}`,
      `version=${target.version}`, `digest=${target.digest}`, `url=${target.url}`, `asset=${target.asset}`,
      `checksum_url=${target.checksumUrl}`, ''].join('\n'));
  }
}
if (process.argv[1] && pathToFileURL(process.argv[1]).href === import.meta.url) {
  try { main(process.argv.slice(2)); }
  catch (error) { console.error(error.message); process.exitCode = 1; }
}
