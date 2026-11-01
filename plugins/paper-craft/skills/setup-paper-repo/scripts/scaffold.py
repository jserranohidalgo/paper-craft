#!/usr/bin/env python3
"""Scaffold a paper repository from the paper-craft template.

Harness-neutral: plain Python 3, no dependencies. Never overwrites an existing file. It reports
what it created and what it skipped, so it is safe to run on a repo that already exists.

usage:
  python3 scaffold.py TARGET_DIR --short NAME --topic TEXT --venue-name TEXT --venue-slug SLUG \
      --deadline YYYY-MM-DD [--plugin-wiki-url URL] [--dry-run]
"""
import argparse
import datetime
import pathlib
import shutil
import sys

TEMPLATE = pathlib.Path(__file__).resolve().parent.parent / "template"
DEFAULT_WIKI_URL = "https://github.com/jserranohidalgo/paper-craft/tree/main/plugins/paper-craft/wiki"
RENAMES = {"gitignore": ".gitignore"}  # dotfiles are stored without the dot in the template
TEXT_SUFFIXES = {".md", ".tex", ".bib", ""}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("target")
    ap.add_argument("--short", required=True, help="short paper/repo name, e.g. functor-tdd")
    ap.add_argument("--topic", required=True, help="one-sentence topic of the paper")
    ap.add_argument("--venue-name", required=True, help="e.g. 'ICFP 2027 (PACMPL)'")
    ap.add_argument("--venue-slug", required=True, help="venue page in the plugin wiki, e.g. icfp")
    ap.add_argument("--deadline", required=True, help="submission deadline, YYYY-MM-DD")
    ap.add_argument("--plugin-wiki-url", default=DEFAULT_WIKI_URL)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    datetime.date.fromisoformat(a.deadline)  # validate
    subst = {
        "@@PAPER_SHORT@@": a.short,
        "@@PAPER_TOPIC@@": a.topic,
        "@@VENUE_NAME@@": a.venue_name,
        "@@VENUE_SLUG@@": a.venue_slug,
        "@@DEADLINE@@": a.deadline,
        "@@PLUGIN_WIKI_URL@@": a.plugin_wiki_url,
        "@@TODAY@@": datetime.date.today().isoformat(),
    }
    target = pathlib.Path(a.target).expanduser().resolve()
    created, skipped = [], []
    for src in sorted(TEMPLATE.rglob("*")):
        if src.is_dir():
            continue
        rel = src.relative_to(TEMPLATE)
        rel = rel.with_name(RENAMES.get(rel.name, rel.name))
        dst = target / rel
        if dst.exists():
            skipped.append(str(rel))
            continue
        created.append(str(rel))
        if a.dry_run:
            continue
        dst.parent.mkdir(parents=True, exist_ok=True)
        if src.suffix in TEXT_SUFFIXES:
            text = src.read_text(encoding="utf-8")
            for k, v in subst.items():
                text = text.replace(k, v)
            dst.write_text(text, encoding="utf-8")
        else:
            shutil.copy2(src, dst)

    print(f"target: {target}{' (dry run)' if a.dry_run else ''}")
    print(f"created ({len(created)}):", *created, sep="\n  ")
    print(f"skipped, already present ({len(skipped)}):", *skipped, sep="\n  ")
    leftovers = [p for p in created if not a.dry_run and "@@" in (target / p).read_text(encoding="utf-8", errors="ignore")]
    if leftovers:
        print("WARNING: unreplaced placeholders in:", *leftovers, sep="\n  ")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
