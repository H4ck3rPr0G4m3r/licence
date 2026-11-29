# Versioning policy

Your other repositories link to a **specific version** of this licence.
Each version must therefore stay fixed forever. These rules make sure it
does.

## Version numbers: `MAJOR.MINOR`

| Bump | When | Example |
|---|---|---|
| **MAJOR** (`1.0` → `2.0`) | Rights or obligations change in either direction: something allowed becomes forbidden, a new condition is added, the commercial terms change, or the governing law changes. | Banning donations, changing the attribution format |
| **MINOR** (`1.0` → `1.1`) | Wording becomes clearer, or typos are fixed, **without** changing what anyone may or must do. | Rewording §4.3 for clarity, fixing a cross-reference |

If you're unsure, bump MAJOR. Projects never move to a new version on
their own (§13.2), so a cautious bump does no harm.

## Rules

1. **Published versions are immutable.** Never edit anything under
   `versions/vX.Y/` once it has been merged. A typo fix is a new MINOR
   version. CI enforces this.
2. **The root `LICENSE.md` is always the newest version.** It must be
   byte-for-byte identical to the newest file in `versions/`. CI enforces
   this too.
3. **Every version gets a git tag** (`v1.0`, `v1.1`, …) on the commit that
   publishes it.
4. **Every version gets a `CHANGELOG.md` entry** that lists what changed
   and the sections affected.

## Releasing a new version

1. Copy the latest `versions/vX.Y/` to the new version folder, for example
   `versions/v1.1/`.
2. Edit `versions/v1.1/LICENSE.md`. Update the version number, the
   effective date, the identifier (`LicenseRef-NPZ-SL-1.1`) and the
   closing line.
3. Copy it to the root: `cp versions/v1.1/LICENSE.md LICENSE.md`.
4. Add an entry at the top of `CHANGELOG.md`. Update `SUMMARY.md` and the
   templates if needed.
5. Open a PR. After CI passes, merge it and tag the commit:
   ```sh
   git tag -a v1.1 -m "NPZ Source Licence 1.1"
   git push origin v1.1
   ```
6. Optional: update your other repos to the new version. Change their
   `LICENSE` stub and SPDX identifiers only if you want them to move.
