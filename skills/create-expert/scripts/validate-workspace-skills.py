#!/usr/bin/env python3
"""Cross-platform validator for CueFlow / workspace Agent Skills."""

from __future__ import annotations

import re
import sys
from pathlib import Path

FRONTMATTER_RE = re.compile(r"^---\r?\n(.*?)\r?\n---", re.DOTALL)
NAME_RE = re.compile(r"^[a-z0-9-]+$")
LINK_RE = re.compile(r"\]\(((?:references|scripts)/[^)]+)\)")


def extract_field(frontmatter: str, key: str) -> str:
    match = re.search(rf"^{re.escape(key)}:\s*(.+?)\s*$", frontmatter, re.MULTILINE)
    return match.group(1).strip() if match else ""


def validate(target_dir: Path) -> int:
    skills = sorted(target_dir.rglob("SKILL.md"))
    if not skills:
        print(f"NO SKILL.md FOUND UNDER: {target_dir}")
        return 0

    seen_names: dict[str, str] = {}
    errors: list[str] = []
    warnings: list[str] = []

    for skill_file in skills:
        rel = skill_file.relative_to(target_dir).as_posix()
        content = skill_file.read_text(encoding="utf-8")
        lines = len(content.splitlines())
        dir_name = skill_file.parent.name

        fm_match = FRONTMATTER_RE.match(content)
        if not fm_match:
            errors.append(f"Missing YAML frontmatter: {rel}")
            continue

        fm = fm_match.group(1)
        name = extract_field(fm, "name")
        desc = extract_field(fm, "description")
        dmi = extract_field(fm, "disable-model-invocation") or "-"

        if not NAME_RE.match(name) or len(name) > 64:
            errors.append(
                f"Invalid name '{name}' in {rel} (must match ^[a-z0-9-]+$, <=64 chars)"
            )
        if name and dir_name != name:
            warnings.append(
                f"Directory name '{dir_name}' != frontmatter name '{name}' in {rel}"
            )
        if name in seen_names:
            errors.append(f"Duplicate skill name '{name}': {rel} and {seen_names[name]}")
        elif name:
            seen_names[name] = rel

        if not desc or len(desc) > 1024:
            errors.append(f"Invalid/empty description in {rel} (len={len(desc)})")
        if lines >= 500:
            errors.append(f"SKILL.md exceeds 500 lines ({lines}): {rel}")

        for link in LINK_RE.findall(content):
            if "\\" in link:
                errors.append(f"Windows-style backslash in link '{link}' in {rel}")
                continue
            target = skill_file.parent / link
            if not target.exists():
                errors.append(f"Broken link '{link}' in {rel}")

        if name.startswith("expert-") and "task-worker" not in content:
            warnings.append(
                f"Expert skill '{name}' does not declare task-worker layering boundary: {rel}"
            )

        print(
            f"OK   | {name:<28} | lines={lines:3d} | desc={len(desc):3d} | manual={dmi:<5} | {rel}"
        )

    if warnings:
        print("\n=== WARNINGS ===")
        for item in warnings:
            print(f"WARN | {item}")

    if errors:
        print("\n=== ERRORS ===")
        for item in errors:
            print(f"ERR  | {item}")
        return 1

    print(
        f"\nPASSED: {len(skills)} skill(s) validated with 0 errors and {len(warnings)} warning(s)."
    )
    return 0


if __name__ == "__main__":
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path.cwd()
    if not root.exists():
        print(f"ERR  | Target directory does not exist: {root}")
        sys.exit(1)
    sys.exit(validate(root))
