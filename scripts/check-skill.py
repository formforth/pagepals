"""Check the portable Skill and its offline trigger matrix from the repo root."""
import re
from pathlib import Path

import yaml


def require(condition, message):
    if not condition:
        raise SystemExit(message)


root = Path("skills/pagepals")
entry = root / "SKILL.md"
prefix, header, body = entry.read_text().split("---\n", 2)
meta = yaml.safe_load(header)
require(not prefix and meta["name"] == root.name, "Skill name mismatch")
require(meta["license"] == "MIT", "Expected MIT license")
require(re.fullmatch(r"\d+\.\d+\.\d+", meta["metadata"]["version"]), "Invalid version")
for marker in ("USE FOR:", "DO NOT USE FOR:"):
    require(meta["description"].startswith(marker) or "\n" + marker in meta["description"], marker)
for path in root.rglob("*.md"):
    for link in re.findall(r"\]\(([^)]+)\)", path.read_text()):
        if link.startswith("https://"):
            continue
        target = (path.parent / link.split("#")[0]).resolve()
        require(target.is_relative_to(root.resolve()) and target.is_file(), f"{path}: {link}")

suite = root / "evals"
config = yaml.safe_load((suite / "eval.yaml").read_text())
require(config["skill"] == root.name and config["config"]["executor"] == "mock", "Invalid suite")
ids, prompts, modes = set(), set(), set()
for pattern in config["tasks"]:
    for path in suite.glob(pattern):
        task = yaml.safe_load(path.read_text())
        prompt = task["inputs"]["prompt"].strip()
        require(prompt and prompt not in prompts and task["id"] not in ids, f"Duplicate or empty: {path}")
        prompts.add(prompt)
        ids.add(task["id"])
        grader, = task["graders"]
        mode = grader["config"]["mode"]
        require(grader["type"] == "trigger" and grader["config"]["skill_path"] == str(entry), path)
        require(task["expected"]["should_trigger"] is (mode == "positive"), path)
        modes.add(mode)
require(modes == {"positive", "negative"}, "Need positive and negative trigger cases")
print(f"PagePals metadata, links and {len(ids)} trigger fixtures passed")
