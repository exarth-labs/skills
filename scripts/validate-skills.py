#!/usr/bin/env python3
"""Check every plugin and skill, then print size estimates. Exit 1 on any error. Needs PyYAML."""
import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
errors = []


def tokens(text):
    return round(len(text) / 4)  # rough estimate, ~4 characters per token; real tokenizers differ


market = json.loads((ROOT / ".claude-plugin/marketplace.json").read_text())
plugins = {}
for entry in market["plugins"]:
    pdir = (ROOT / entry["source"]).resolve()
    manifest = json.loads((pdir / ".claude-plugin/plugin.json").read_text())
    if manifest["name"] != entry["name"]:
        errors.append(f"{pdir}: plugin.json name {manifest['name']} != marketplace {entry['name']}")
    plugins[entry["name"]] = pdir

skills, desc_tokens, body_tokens = {}, 0, {}
for pname, pdir in plugins.items():
    for path in sorted(pdir.glob("skills/*/SKILL.md")):
        text = path.read_text()
        parts = text.split("---", 2)
        rel = path.relative_to(ROOT)
        try:
            meta = yaml.safe_load(parts[1])
        except yaml.YAMLError as e:
            errors.append(f"{rel}: invalid YAML frontmatter: {str(e).splitlines()[0]}")
            continue
        if meta.get("name") != path.parent.name:
            errors.append(f"{rel}: name '{meta.get('name')}' != folder '{path.parent.name}'")
        desc = meta.get("description") or ""
        if not desc or len(desc) > 1024:
            errors.append(f"{rel}: description empty or over 1024 characters ({len(desc)})")
        for ref in re.findall(r"`(references/[\w./-]+\.md)`", text):
            if not (path.parent / ref).exists():
                errors.append(f"{rel}: missing {ref}")
        skills[(pname, path.parent.name)] = text
        desc_tokens += tokens(desc)
        body_tokens[f"{pname}:{path.parent.name}"] = tokens(text)

for (pname, sname), text in skills.items():
    for ref_plugin, ref_skill in re.findall(r"`(exarth-[a-z]+):([a-z-]+)`", text):
        if (ref_plugin, ref_skill) not in skills:
            errors.append(f"{pname}:{sname}: dead reference {ref_plugin}:{ref_skill}")

for path in ROOT.rglob("*"):
    if path.is_file() and path.suffix in {".md", ".json"} and ".git" not in path.parts:
        text = path.read_text(encoding="utf-8", errors="ignore")
        for old in ("django-backend", "django-migrations"):
            if old in text:
                errors.append(f"{path.relative_to(ROOT)}: stale name '{old}'")

rules = ROOT / "plugins/engineering/rules.md"
print(f"plugins {len(plugins)}, skills {len(skills)}")
print(f"always-on rules.md ~{tokens(rules.read_text())} tokens (rough, ~4 chars/token)")
print(f"all descriptions ~{desc_tokens} tokens (rough)")
print(f"one loaded skill ~{min(body_tokens.values())}-{max(body_tokens.values())} tokens (rough)")
for e in errors:
    print("ERROR", e)
sys.exit(1 if errors else 0)
