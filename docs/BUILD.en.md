# Build

> Chinese is the primary language. [中文](BUILD.md) · [日本語](BUILD.ja.md)

Requires Python 3.9+ (standard library only); building `.pkg` requires macOS.

## Generate the data

```bash
python3 tools/build_all.py
```

| Script | Output |
|---|---|
| `build_glyphdata.py` | `data/generated/GlyphData-SMuFL.xml` |
| `build_groups.py` | `data/generated/Groups-SMuFL.plist`, `data/layout/legacy.json` |
| `build_glyphnames_snapshot.py` | `data/generated/smufl_glyphnames.json` |

`verify.py` checks the result afterwards.

The repository includes the generated classification tables. You can install and use the tables without Python. The [exporter plugin and script](../plugin/README.en.md) require PyObjC in the Python environment that Glyphs uses.

## Update the SMuFL data

```bash
python3 tools/fetch_upstream.py --ref <tag-or-commit>
python3 tools/build_all.py
git diff --stat data/
```

`fetch_upstream.py` uses the GitHub contents API and updates `VERSION.json`
and `SHA256SUMS`. The current data follows the 1.5 draft on `gh-pages`.

If Python reports `CERTIFICATE_VERIFY_FAILED`, point `SSL_CERT_FILE` at the
system or certifi CA bundle and retry. This is a Python certificate
configuration issue, not a problem with the upstream data.

## Install and package

```bash
./install/install.sh              # development install
./install/install.sh --uninstall
./install/build-release.sh        # 4 packages + manual files in release/
```

## Plugin

```bash
./plugin/build.sh          # build/SMuFL Metadata.glyphsPlugin
```

The bundle is the `plugin/bundle/` GlyphsSDK skeleton plus the exporter and the
generated `smufl_glyphnames.json`. `build-release.sh` calls it.

## Tests

```bash
./install/test-install.sh  # macOS only, tests installation and removal in a temporary home
cd plugin
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

## Editing the sidebar

Edit `data/layout/sidebar.json`:

- group: `{"name": ..., "icon": ..., "children": [...]}`
- leaf: `{"name": ..., "range": "<ranges.json key>"}` or
  `{"name": ..., "class": "<classes.json key>"}`
- `languages[0].precreate` defines the startup-window entries; `from` accepts
  `all` / `category:<name>` / `basics:<name>` / `name:<leaf name>`.

A few curated groups use `list` for explicit canonical names. Running `python3 tools/build_all.py` generates `data/layout/legacy.json` as a byte-for-byte copy. The old path is deprecated. New clients should read `sidebar.json` directly.

> Keep the zero-width space (U+200B) at the end of the `Flags` label. It prevents Glyphs from translating the label through `categories.strings`, while the sidebar still displays `Flags`.
