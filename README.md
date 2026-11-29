<img src="assets/icon.svg" width="64" height="64" alt="">

# NPZ Source Licence

This repository holds the shared licence for projects by
**Nagy Péter Zalán (H4ck3r_pr0_g4m3r)**. Other repositories link to a
specific, permanent version of it.

**Current version:** [1.0](versions/v1.0/LICENSE.md) · `LicenseRef-NPZ-SL-1.0` · effective 2026-11-29

| File | Purpose |
|---|---|
| [`LICENSE.md`](LICENSE.md) | Full licence text, always the newest version |
| [`SUMMARY.md`](SUMMARY.md) | Plain-language summary (not legally binding) |
| [`versions/`](versions/) | Permanent copies of every version (never edited) |
| [`CHANGELOG.md`](CHANGELOG.md) | What changed in each version |
| [`VERSIONING.md`](VERSIONING.md) | How versions are numbered and released |
| [`templates/`](templates/) | Files you can paste into other repos |

## In one paragraph

You may read, run and modify these projects for personal use. You may
publish your own project based on one of them only if you have changed it
**substantially** and you **give credit**. **Commercial use requires
written permission.** The full terms are in [`LICENSE.md`](LICENSE.md).

## Using it in another repo

1. **Add a `LICENSE` file** to the repo. Copy
   [`templates/LICENSE`](templates/LICENSE), then fill in the year and the
   project name. A short local file is still needed, because the licence
   travels with every copy of the code. A link alone can get lost.
2. **Add the licence section to the README.** Copy
   [`templates/README-snippet.md`](templates/README-snippet.md). It
   includes a badge.
3. *(Optional)* **Add SPDX headers** to source files. See
   [`templates/file-headers.md`](templates/file-headers.md).

Always link to a **tagged version**, not to `master`:

```
https://github.com/H4ck3rPr0G4m3r/licence/blob/v1.0/LICENSE.md
```

The tag keeps a project on the exact terms it was released under, even
after newer versions come out.

## Tracking changes

- Every version is kept forever in `versions/vX.Y/` and tagged `vX.Y`.
- `CHANGELOG.md` records what changed and which sections were affected.
- CI ([`scripts/check-versions.sh`](scripts/check-versions.sh)) fails if a
  published version is edited or deleted. It also fails if the root
  `LICENSE.md` does not match the newest version, or if the newest version
  has no changelog entry.

## Permission requests

Email **nagy.peter.zalan@gmail.com** for commercial use, AI or dataset use,
or to ask whether your changes count as a substantial modification.

---

<sub>The licence text may be copied word for word. Changing it is not
allowed. A modified licence based on this one must use a different
name.</sub>
