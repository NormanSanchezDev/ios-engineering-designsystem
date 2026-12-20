"""Version the repository from the commits merged into the release branch.

Usage: release.py [--dry-run]
"""
import json
import os
import re
import subprocess
import sys
from datetime import date
from pathlib import Path

CHANGELOG = Path('CHANGELOG.md')
README = Path('README.md')
PLUGIN = Path('.claude-plugin/plugin.json')
SUBJECT = re.compile(r'^(?P<type>[a-z]+)(?:\((?P<scope>[^)]*)\))?(?P<breaking>!)?:\s*(?P<text>.+)$')
SECTIONS = {'feat': 'Added', 'fix': 'Fixed', 'perf': 'Changed', 'refactor': 'Changed'}
ORDER = ('Added', 'Changed', 'Deprecated', 'Removed', 'Fixed', 'Security')


def git(*arguments):
    return subprocess.run(['git', *arguments], check=True, capture_output=True, text=True).stdout.strip()


def parse(version):
    return tuple(int(part) for part in version.split('.'))


def last_version():
    tags = [tag for tag in git('tag', '--merged', 'HEAD').split() if re.fullmatch(r'\d+\.\d+\.\d+', tag)]
    if not tags:
        sys.exit('No version tag found. Create the first tag by hand.')
    return max(tags, key=parse)


def changes(since):
    """Return the changelog entries and the level of the commits after a tag."""
    log = git('log', '--no-merges', '--reverse', '--format=%s%x1f%b%x1e', f'{since}..HEAD')
    entries, level = {}, None
    for record in filter(None, (item.strip() for item in log.split('\x1e'))):
        subject, _, body = record.partition('\x1f')
        match = SUBJECT.match(subject.strip())
        if not match:
            continue
        breaking = bool(match['breaking']) or 'BREAKING CHANGE' in body
        section = SECTIONS.get(match['type']) or ('Changed' if breaking else None)
        if not section:
            continue
        text = match['text'][0].upper() + match['text'][1:]
        text = text if text.endswith('.') else text + '.'
        entries.setdefault(section, []).append(f'- **Breaking:** {text}' if breaking else f'- {text}')
        found = 'breaking' if breaking else 'feature' if match['type'] == 'feat' else 'patch'
        level = max((level, found), key=(None, 'patch', 'feature', 'breaking').index)
    return entries, level


def bump(version, level):
    major, minor, patch = parse(version)
    if level == 'breaking':
        return f'{major + 1}.0.0' if major else f'0.{minor + 1}.0'
    if level == 'feature':
        return f'{major}.{minor + 1}.0'
    return f'{major}.{minor}.{patch + 1}'


def manual_entries(body):
    entries, section = {}, None
    for line in body.splitlines():
        if line.startswith('### '):
            section = line[4:].strip()
        elif line.strip() and section:
            entries.setdefault(section, []).append(line)
    return entries


def update_changelog(previous, version, entries):
    """Move the pending notes into a new version section and return them."""
    text = CHANGELOG.read_text(encoding='utf-8')
    pattern = re.compile(r'## \[Unreleased\]\n(.*?)(?=^## \[|^\[Unreleased\]:|\Z)', re.DOTALL | re.MULTILINE)
    pending = pattern.search(text)
    if not pending:
        sys.exit('CHANGELOG.md has no [Unreleased] section.')
    merged = manual_entries(pending[1])
    for section, lines in entries.items():
        merged.setdefault(section, []).extend(line for line in lines if line not in merged.get(section, []))
    names = sorted(merged, key=lambda name: ORDER.index(name) if name in ORDER else len(ORDER))
    notes = '\n\n'.join(f'### {name}\n\n' + '\n'.join(merged[name]) for name in names)
    section = f'## [Unreleased]\n\n## [{version}] - {date.today().isoformat()}\n\n{notes}\n\n'
    text = text[:pending.start()] + section + text[pending.end():]
    link = re.search(r'^\[Unreleased\]: (?P<base>\S+?)/compare/\S+$', text, re.MULTILINE)
    if link:
        base = link['base']
        links = f'[Unreleased]: {base}/compare/{version}...HEAD\n[{version}]: {base}/compare/{previous}...{version}'
        text = text[:link.start()] + links + text[link.end():]
    CHANGELOG.write_text(text, encoding='utf-8')
    return notes


def update_versions(previous, version):
    if PLUGIN.exists():
        manifest = json.loads(PLUGIN.read_text(encoding='utf-8'))
        manifest['version'] = version
        PLUGIN.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    if README.exists():
        text = README.read_text(encoding='utf-8')
        for template in ('badge/version-{}-', 'badge/plugin-{}-', 'Version {}"', 'version {}"', 'from: "{}"', 'starting at `{}`'):
            text = text.replace(template.format(previous), template.format(version))
        README.write_text(text, encoding='utf-8')


def main():
    dry_run = '--dry-run' in sys.argv
    previous = last_version()
    entries, level = changes(previous)
    if not level:
        print(f'Nothing to release since {previous}.')
        return
    version = bump(previous, level)
    print(f'{previous} -> {version} ({level})')
    if dry_run:
        for section, lines in entries.items():
            print(f'### {section}', *lines, sep='\n')
        return
    notes = update_changelog(previous, version, entries)
    update_versions(previous, version)
    git('add', '--update')
    git('commit', '-m', f'chore(release): {version}')
    git('tag', version)
    git('push', '--atomic', 'origin', 'HEAD:release', version)
    notes_file = Path(os.environ.get('RUNNER_TEMP', '/tmp')) / 'notes.md'
    notes_file.write_text(notes + '\n', encoding='utf-8')
    subprocess.run(['gh', 'release', 'create', version, '--verify-tag', '--title', version, '--notes-file', str(notes_file)], check=True)


if __name__ == '__main__':
    main()
