#!/usr/bin/env python3
"""Sync local music player updates from upstream mornyeapp/Mornye.

Usage:
  python3 scripts/sync_upstream.py status [--no-fetch]
  python3 scripts/sync_upstream.py diff [--commit <sha>]
  python3 scripts/sync_upstream.py apply [--dry-run] [--commit <sha>]
  python3 scripts/sync_upstream.py mark-synced <sha>
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONFIG_PATH = ROOT / ".upstream-sync.json"


def run(args: list[str], *, check: bool = True) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        args,
        cwd=ROOT,
        text=True,
        capture_output=True,
        check=check,
    )


def load_config() -> dict:
    return json.loads(CONFIG_PATH.read_text(encoding="utf-8"))


def save_config(config: dict) -> None:
    CONFIG_PATH.write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")


def ensure_remote(config: dict) -> str:
    remote = config["upstream_remote"]
    res = run(["git", "remote", "get-url", remote], check=False)
    if res.returncode != 0:
        run(["git", "remote", "add", remote, config["upstream_url"]])
        print(f"Added remote '{remote}' -> {config['upstream_url']}")
    return remote


def fetch_upstream(config: dict) -> str:
    remote = ensure_remote(config)
    branch = config["upstream_branch"]
    print(f"Fetching {remote}/{branch}...")
    run(["git", "fetch", remote, branch])
    return f"{remote}/{branch}"


def is_shim(rel: str) -> bool:
    path = ROOT / rel
    if not path.is_file():
        return False
    try:
        head = path.read_text(encoding="utf-8", errors="ignore")[:240]
        return "STANDALONE-SHIM" in head
    except OSError:
        return False


def classify_file(rel: str, config: dict) -> str:
    if any(rel.startswith(prefix) for prefix in config["ignored_prefixes"]):
        return "ignored"
    if rel in set(config["protected_files"]) or is_shim(rel):
        return "protected"
    if (ROOT / rel).exists():
        return "kept"
    return "removed"


def changed_files(rev_range: str) -> list[str]:
    res = run(["git", "diff", "--name-only", rev_range])
    return [line.strip() for line in res.stdout.splitlines() if line.strip()]


def cmd_status(args: argparse.Namespace) -> int:
    config = load_config()
    ref = f"{config['upstream_remote']}/{config['upstream_branch']}"
    if not args.no_fetch:
        ref = fetch_upstream(config)

    base = config["last_synced_commit"]
    res = run(["git", "log", "--oneline", "--reverse", f"{base}..{ref}"], check=False)
    if res.returncode != 0:
        print(f"Error listing commits for {base}..{ref}: {res.stderr.strip()}", file=sys.stderr)
        return 1

    commits = [line for line in res.stdout.splitlines() if line.strip()]
    if not commits:
        print(f"Already up to date with {ref} (at {base}).")
        return 0

    counts = {"PLAYER": 0, "MIXED": 0, "SKIP": 0, "REVIEW": 0}
    print(f"\nNew upstream commits since {base} ({len(commits)} total):\n")
    for line in commits:
        sha, _, subject = line.partition(" ")
        files = changed_files(f"{sha}^..{sha}")
        cats = {classify_file(f, config) for f in files}
        has_kept = "kept" in cats
        has_protected = "protected" in cats
        has_other = bool(cats & {"ignored", "removed"})
        if has_kept and not has_other and not has_protected:
            tag = "PLAYER"
        elif has_kept or has_protected:
            tag = "MIXED" if has_other else "REVIEW"
        else:
            tag = "SKIP"
        counts[tag] += 1
        kept_list = [f for f in files if classify_file(f, config) == "kept"]
        prot_list = [f for f in files if classify_file(f, config) == "protected"]
        if tag == "SKIP" and not args.verbose:
            continue
        print(f"  [{tag:6s}] {sha} {subject}")
        if args.verbose or tag in ("PLAYER", "MIXED", "REVIEW"):
            for f in kept_list[:5]:
                print(f"           + {f}")
            if len(kept_list) > 5:
                print(f"           + ... ({len(kept_list) - 5} more kept files)")
            for f in prot_list[:3]:
                print(f"           ! {f} (protected/shim - manual review)")

    print(
        f"\nSummary: {counts['PLAYER']} player, {counts['MIXED']} mixed, "
        f"{counts['REVIEW']} review, {counts['SKIP']} skip"
    )
    print("\nNext steps:")
    print("  - Inspect kept diffs: python3 scripts/sync_upstream.py diff")
    print("  - Dry-run apply:      python3 scripts/sync_upstream.py apply --dry-run")
    print("  - Apply player patch: python3 scripts/sync_upstream.py apply")
    return 0


def cmd_diff(args: argparse.Namespace) -> int:
    config = load_config()
    ref = args.commit or f"{config['upstream_remote']}/{config['upstream_branch']}"
    rev_range = f"{args.commit}^..{args.commit}" if args.commit else f"{config['last_synced_commit']}..{ref}"
    files = [f for f in changed_files(rev_range) if classify_file(f, config) == "kept"]
    if not files:
        print("No kept player files changed in that range.")
        return 0
    res = run(["git", "diff", rev_range, "--", *files])
    print(res.stdout)
    return 0


def cmd_apply(args: argparse.Namespace) -> int:
    config = load_config()
    ref = args.commit or f"{config['upstream_remote']}/{config['upstream_branch']}"
    rev_range = f"{args.commit}^..{args.commit}" if args.commit else f"{config['last_synced_commit']}..{ref}"
    all_files = changed_files(rev_range)
    kept = [f for f in all_files if classify_file(f, config) == "kept"]
    protected = [f for f in all_files if classify_file(f, config) == "protected"]

    if not kept:
        print("No kept player files to apply.")
    else:
        patch_res = run(["git", "diff", "--binary", rev_range, "--", *kept])
        apply_cmd = ["git", "apply", "--3way"]
        if args.dry_run:
            apply_cmd.append("--check")
        proc = subprocess.run(
            apply_cmd,
            cwd=ROOT,
            input=patch_res.stdout,
            text=True,
            capture_output=True,
        )
        print(f"Target files ({len(kept)} kept):")
        for f in kept:
            print(f"  - {f}")
        if proc.returncode == 0:
            verb = "Cleanly checkable" if args.dry_run else "Applied cleanly"
            print(f"\n{verb}!")
        else:
            print("\ngit apply reported conflicts/errors:\n" + proc.stderr.strip())
            if not args.dry_run:
                print("\nResolve conflicts, run `dart analyze lib`, then run:")
                print(f"  python3 scripts/sync_upstream.py mark-synced {run(['git', 'rev-parse', '--short', ref]).stdout.strip()}")
            return proc.returncode

    if protected:
        print(f"\nProtected/shim files changed upstream (review manually, {len(protected)}):")
        for f in protected:
            print(f"  ! {f}")
        print(f"Compare with: git diff {rev_range} -- <file>")

    if not args.dry_run and not args.commit:
        head_sha = run(["git", "rev-parse", "--short", ref]).stdout.strip()
        print(f"\nAfter verifying with `dart analyze lib`, record sync with:")
        print(f"  python3 scripts/sync_upstream.py mark-synced {head_sha}")
    return 0


def cmd_mark_synced(args: argparse.Namespace) -> int:
    config = load_config()
    config["last_synced_commit"] = args.commit
    save_config(config)
    print(f"Updated last_synced_commit to {args.commit}")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)

    p_status = sub.add_parser("status", help="Show new upstream commits classified by area")
    p_status.add_argument("--no-fetch", action="store_true", help="Do not run git fetch")
    p_status.add_argument("-v", "--verbose", action="store_true", help="Also list skipped commits")
    p_status.set_defaults(func=cmd_status)

    p_diff = sub.add_parser("diff", help="Show diff filtered to kept player files")
    p_diff.add_argument("--commit", help="Inspect a single upstream commit SHA")
    p_diff.set_defaults(func=cmd_diff)

    p_apply = sub.add_parser("apply", help="3-way apply upstream changes to kept player files")
    p_apply.add_argument("--dry-run", action="store_true", help="Check only without modifying files")
    p_apply.add_argument("--commit", help="Apply a single upstream commit SHA")
    p_apply.set_defaults(func=cmd_apply)

    p_mark = sub.add_parser("mark-synced", help="Update last_synced_commit in .upstream-sync.json")
    p_mark.add_argument("commit", help="Upstream commit SHA now synced")
    p_mark.set_defaults(func=cmd_mark_synced)

    args = parser.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
