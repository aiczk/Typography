#!/usr/bin/env python3
"""
Typography Release Script

Creates versioned .unitypackage with:
- Unique GUIDs for all assets
- Versioned paths (Assets/Typography/v{version}/...)
- Release notes extraction from CHANGELOG.md

Usage:
    python release.py v3.0.0              # Create release
    python release.py v3.0.0 --dry-run    # Preview only
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
import tempfile
import uuid
from pathlib import Path
from typing import Optional

# =============================================================================
# Configuration
# =============================================================================

SCRIPT_DIR = Path(__file__).resolve().parent
PROJECT_ROOT = SCRIPT_DIR.parent.parent
SHADER_PATHS = [
    PROJECT_ROOT / "Shader" / "Typography.shader",
    PROJECT_ROOT / "Shader" / "Imagery.shader",
    PROJECT_ROOT / "Shader" / "Particler.shader",
]
CHANGELOG_PATH = PROJECT_ROOT / "CHANGELOG.md"

EXCLUDE_PATTERNS = [
    r'\.git', r'\.github', r'\.claude', r'__pycache__', r'\.pyc$',
    r'\.DS_Store', r'Thumbs\.db', r'\.vs', r'\.idea', r'\.vscode',
    r'tmpclaude-', r'\.backup', r'CLAUDE\.md', r'Other/',
    r'Prefab/OptimizedShaders',
    r'\.v?[\d.]+\.shader$', r'\.unitypackage$',
]

SHADER_PATH_PATTERN = re.compile(r'^(Shader\s+")([^"]+)(")', re.MULTILINE)


# =============================================================================
# File I/O Helpers
# =============================================================================

def read_text(path: Path) -> str:
    """Read text file preserving line endings."""
    with open(path, 'r', encoding='utf-8', newline='') as f:
        return f.read()


def write_text(path: Path, content: str) -> None:
    """Write text file preserving line endings."""
    with open(path, 'w', encoding='utf-8', newline='') as f:
        f.write(content)


def should_exclude(path: str) -> bool:
    """Check if path matches any exclusion pattern."""
    return any(re.search(p, path) for p in EXCLUDE_PATTERNS)


# =============================================================================
# GUID Utilities
# =============================================================================

def generate_guid() -> str:
    """Generate Unity-style GUID (32 hex chars)."""
    return uuid.uuid4().hex


def extract_guid(meta_path: Path) -> Optional[str]:
    """Extract GUID from .meta file."""
    if not meta_path.exists():
        return None
    match = re.search(r'guid:\s*([a-f0-9]+)', read_text(meta_path))
    return match.group(1) if match else None


def replace_guid_in_meta(content: str, new_guid: str) -> str:
    """Replace the meta file's own GUID, leaving any importer references alone."""
    return re.sub(r'guid:\s*[a-f0-9]{32}', f'guid: {new_guid}', content, count=1)


def update_guids_in_content(content: str, guid_map: dict[str, str]) -> str:
    """Replace all GUIDs in content using single-pass regex."""
    def replacer(m):
        return f'guid: {guid_map.get(m.group(1), m.group(1))}'
    return re.sub(r'guid: ([a-f0-9]{32})', replacer, content)


# =============================================================================
# Shader Processing
# =============================================================================

def update_shader_path(shader_path: Path, new_path: str) -> Optional[str]:
    """Update shader path declaration. Returns old path."""
    content = read_text(shader_path)
    lines = content.split('\n')

    for i, line in enumerate(lines):
        match = SHADER_PATH_PATTERN.match(line)
        if match:
            old_path = match.group(2)
            lines[i] = f'{match.group(1)}{new_path}{match.group(3)}'
            write_text(shader_path, '\n'.join(lines))
            return old_path
    return None


# =============================================================================
# Changelog
# =============================================================================

def extract_release_notes(version: str) -> Optional[str]:
    """Extract release notes for version from CHANGELOG.md."""
    if not CHANGELOG_PATH.exists():
        return None

    content = read_text(CHANGELOG_PATH)
    version_pat = re.compile(rf'^## \[{re.escape(version)}\]')
    section_end = re.compile(r'^## \[|^---\s*$')

    lines = []
    in_section = False

    for line in content.split('\n'):
        if version_pat.match(line):
            in_section = True
        elif in_section and section_end.match(line):
            break
        if in_section:
            lines.append(line)

    while lines and not lines[-1].strip():
        lines.pop()

    return '\n'.join(lines) if lines else None


# =============================================================================
# Unity Package
# =============================================================================

def version_asmdef(content: str, version: str) -> str:
    """Add version suffix to asmdef name and references."""
    data = json.loads(content)
    if 'name' in data:
        data['name'] = f"{data['name']}.v{version}"
    if 'references' in data:
        data['references'] = [
            f"{ref}.v{version}" if ref.startswith('Typography') else ref
            for ref in data['references']
        ]
    return json.dumps(data, indent=4, ensure_ascii=False)


def collect_package_files(shader_overrides: Optional[dict[Path, Path]] = None) -> tuple[list, dict[str, str]]:
    """Collect files and build GUID map. Returns (files, guid_map).

    shader_overrides maps original SHADER_PATH -> versioned temp shader path.
    """
    files = []
    guid_map = {}
    overrides = shader_overrides or {}

    for path in PROJECT_ROOT.rglob('*'):
        rel = str(path.relative_to(PROJECT_ROOT)).replace('\\', '/')
        if should_exclude(rel):
            continue

        if path.is_dir():
            meta = Path(str(path) + '.meta')
        else:
            if path.suffix == '.meta':
                continue
            meta = path.with_suffix(path.suffix + '.meta')

        if not meta.exists():
            continue

        old_guid = extract_guid(meta)
        new_guid = generate_guid()
        if old_guid:
            guid_map[old_guid] = new_guid

        if path.is_dir():
            files.append((None, meta, rel, new_guid))
        elif path in overrides:
            files.append((overrides[path], meta, rel, new_guid))
        else:
            files.append((path, meta, rel, new_guid))

    return files, guid_map


def write_package_entry(
    gdir: Path,
    file_path: Optional[Path],
    meta_path: Path,
    pathname: str,
    new_guid: str,
    guid_map: dict[str, str],
    version: str
) -> None:
    """Write single entry to package directory."""
    gdir.mkdir(exist_ok=True)

    if file_path:
        if file_path.suffix == '.asmdef':
            content = version_asmdef(read_text(file_path), version)
            write_text(gdir / "asset", content)
        elif file_path.suffix in ('.mat', '.prefab'):
            # Update GUID references in Unity YAML files
            content = update_guids_in_content(read_text(file_path), guid_map)
            write_text(gdir / "asset", content)
        else:
            shutil.copy2(file_path, gdir / "asset")

    write_text(gdir / "pathname", pathname)

    meta_content = replace_guid_in_meta(read_text(meta_path), new_guid)
    write_text(gdir / "asset.meta", meta_content)


def create_unitypackage(version: str, shader_overrides: Optional[dict[Path, Path]] = None) -> Path:
    """Create .unitypackage with versioned paths and new GUIDs."""
    output_path = PROJECT_ROOT / f"Typography.v{version}.unitypackage"
    files, guid_map = collect_package_files(shader_overrides)

    print(f"  Files: {len(files)} items")

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        archtemp_dir = tmp / "archtemp"
        archtemp_dir.mkdir()

        for file_path, meta_path, rel, new_guid in files:
            pathname = f"Assets/Typography/v{version}/{rel}"
            write_package_entry(
                archtemp_dir / new_guid,
                file_path, meta_path, pathname, new_guid, guid_map, version
            )

        # Create tar.gz
        archtemp = tmp / "archtemp.tar"
        subprocess.run(
            ["tar", "-cf", str(archtemp), "-C", str(archtemp_dir)] +
            [d.name for d in archtemp_dir.iterdir()],
            check=True, capture_output=True
        )
        subprocess.run(["gzip", "-f", str(archtemp)], check=True, capture_output=True)
        shutil.copy2(tmp / "archtemp.tar.gz", output_path)

    print(f"  Output: {output_path.name} ({output_path.stat().st_size / 1024:.1f} KB)")
    return output_path


# =============================================================================
# Main
# =============================================================================

def prepare_release(version: str, dry_run: bool = False) -> bool:
    """Prepare release package."""
    v = version.lstrip('v')
    suffix = " (dry-run)" if dry_run else ""

    print(f"\n{'='*50}")
    print(f"Release Typography v{v}{suffix}")
    print(f"{'='*50}\n")

    missing = [p for p in SHADER_PATHS if not p.exists()]
    if missing:
        for p in missing:
            print(f"Error: Shader not found at {p}")
        return False

    temp_dir = tempfile.TemporaryDirectory(prefix='typography-release-')
    temp_root = Path(temp_dir.name)
    temp_shaders: dict[Path, Path] = {
        p: temp_root / f'{p.stem}.v{v}.shader' for p in SHADER_PATHS
    }

    try:
        print("[1/4] Copying shaders...")
        if not dry_run:
            for src, tmp in temp_shaders.items():
                shutil.copy2(src, tmp)
        for tmp in temp_shaders.values():
            print(f"  Temp: {tmp.name}")

        print("\n[2/4] Updating shader paths...")
        for src, tmp in temp_shaders.items():
            # Derive versioned path from shader filename, e.g.
            # Typography.shader -> GekikaraStore/{v}/Typography
            stem = src.stem  # e.g. "Typography"
            new_path = f"GekikaraStore/{v}/{stem}"
            if dry_run:
                match = SHADER_PATH_PATTERN.search(read_text(src))
                old_path = match.group(2) if match else "???"
            else:
                old_path = update_shader_path(tmp, new_path)
            if not old_path:
                print(f"Error: Shader path not found in {src.name}")
                return False
            print(f"  {src.name}: {old_path} -> {new_path}")

        print("\n[3/4] Creating .unitypackage...")
        if dry_run:
            print("  (skipped)")
        else:
            create_unitypackage(v, shader_overrides=temp_shaders)

        print("\n[4/4] Extracting release notes...")
        notes = extract_release_notes(v)
        notes_path = PROJECT_ROOT / "RELEASE_NOTES.md"
        if notes:
            if not dry_run:
                write_text(notes_path, notes)
            print(f"  Extracted: {len(notes)} chars")
        else:
            print(f"  Warning: No release notes for v{v}")
            if not dry_run:
                write_text(notes_path, f"## v{v}\n\nNo release notes available.")

    finally:
        cleaned = [tmp.name for tmp in temp_shaders.values() if tmp.exists()]
        temp_dir.cleanup()
        if cleaned:
            print(f"\n  Cleaned up: {', '.join(cleaned)}")

    print(f"\n{'='*50}")
    print("Done!" if not dry_run else "Dry run complete")
    print(f"{'='*50}\n")
    return True


def main():
    parser = argparse.ArgumentParser(description='Typography Release Script')
    parser.add_argument('version', help='Version tag (e.g., v3.0.0)')
    parser.add_argument('--dry-run', action='store_true', help='Preview without writing')
    args = parser.parse_args()
    return 0 if prepare_release(args.version, args.dry_run) else 1


if __name__ == '__main__':
    sys.exit(main())
