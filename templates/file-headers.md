# Source file headers

You can add a short SPDX header to source files. It's optional, but it
makes the licence clear even when someone copies a single file. The
`LicenseRef-` prefix is the SPDX convention for licences that aren't on
the official SPDX list.

```c
// SPDX-FileCopyrightText: <YEAR> Nagy Péter Zalán (H4ck3r_pr0_g4m3r)
// SPDX-License-Identifier: LicenseRef-NPZ-SL-1.0
```

```python
# SPDX-FileCopyrightText: <YEAR> Nagy Péter Zalán (H4ck3r_pr0_g4m3r)
# SPDX-License-Identifier: LicenseRef-NPZ-SL-1.0
```

```html
<!-- SPDX-FileCopyrightText: <YEAR> Nagy Péter Zalán (H4ck3r_pr0_g4m3r) -->
<!-- SPDX-License-Identifier: LicenseRef-NPZ-SL-1.0 -->
```

## package.json / Cargo.toml / pyproject.toml

```json
"license": "SEE LICENSE IN LICENSE"
```

```toml
license-file = "LICENSE"
```

## REUSE-compliant repos (optional)

If you use the [REUSE](https://reuse.software) tool, put the full licence
text in `LICENSES/LicenseRef-NPZ-SL-1.0.md` (copy it from
`versions/v1.0/LICENSE.md`).
