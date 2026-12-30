# Syncing Local Player Updates from Upstream Mornye

This repository (**Mornye Player**) is a standalone Android local music player extracted from [`mornyeapp/Mornye`](https://github.com/mornyeapp/Mornye).

To keep upstream diffs minimal:
- The Dart package name stays `name: mornye` in `pubspec.yaml`, so every kept file preserves its exact path and `package:mornye/...` imports.
- Android installs side-by-side with the main Mornye downloader using `applicationId = "com.zarz.mornye.player"`, label **Mornye Player**, and deep-link scheme `mornyeplayer://search`.
- The few cross-cutting stubs needed so upstream player/library files stay untouched are marked with `// STANDALONE-SHIM` at the top of the file.

## Tracking State

[`.upstream-sync.json`](.upstream-sync.json) records:
- `last_synced_commit` — the baseline upstream commit (`9a11d22` / v5.6.1).
- `protected_files` — entry points and app-identity files that should be reviewed manually instead of overwritten blindly.
- `ignored_prefixes` — removed subsystems (extensions/repo UI, downloads UI, Link, DLNA/Cast, radio/podcasts/audiobooks, recognition, non-Android platforms).

## How to Pull Future Updates

1. Fetch and inspect new upstream commits:
   ```bash
   python3 scripts/sync_upstream.py status
   ```
   Each commit is labeled `PLAYER` (only kept player files), `MIXED` (both kept and removed files), `REVIEW` (touches protected/shim files), or `SKIP` (only removed features).

2. Preview the exact diff for kept player files:
   ```bash
   python3 scripts/sync_upstream.py diff
   # or for one commit:
   python3 scripts/sync_upstream.py diff --commit <sha>
   ```

3. Dry-run and apply with 3-way merge:
   ```bash
   python3 scripts/sync_upstream.py apply --dry-run
   python3 scripts/sync_upstream.py apply
   ```
   Protected files and `// STANDALONE-SHIM` files are listed separately for manual review.

4. Verify and mark synced:
   ```bash
   flutter pub get
   dart analyze lib
   flutter test
   python3 scripts/sync_upstream.py mark-synced <new-upstream-sha>
   ```
