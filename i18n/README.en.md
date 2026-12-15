# SMuFL for Glyphs 4

> Chinese is the primary language; this version is a translation. [中文](../README.md) · [日本語](README.ja.md)

Glyphs 4 is a macOS app. This repository provides SMuFL classification tables and a font metadata exporter for it; data comes from the official SMuFL 1.5 (draft) metadata. The installer also covers the Glyphs 3 folder layout.

This project’s script for Glyphs 4 is now part of the official SMuFL repository: [`scripts/glyphsapp`](https://github.com/w3c-cg/smufl/tree/gh-pages/scripts/glyphsapp).

Everyone should be able to focus fully on the symbols they want to draw, without getting held up by specs and technical details.

## Screenshots

Startup window with the five presets:

![Startup window](../docs/images/startup.png)

Sidebar with both categories:

![Sidebar](../docs/images/sidebar.png)

## Classification tables

| Item | Count |
|---|---|
| Glyphs | 2,940 |
| Classes | 85 |
| Ranges | 132 |
| Sidebar categories | `SMuFL Common Glyphs`, `SMuFL Glyphs` |
| Startup-window presets | 5 |

```text
SMuFL Common Glyphs
├── Staff Structure
├── Clefs & Octaves
├── Notes & Rests
├── Accidentals
├── Time Signatures
├── Repetitions
├── Dynamics
├── Articulations
├── Holds & Pauses
├── Ornaments & Lines
├── Techniques
└── Signs & Texts

SMuFL Glyphs
├── Classes A-Z
└── Ranges A-Z
```

Presets: `SMuFL Common Glyphs` (916), `SMuFL Glyphs` (2,940), `Clefs` (61),
`Time Signatures` (32), `Notes & Rests` (172). Glyphs sort by codepoint.

Anchors: run **Glyph > Set Anchors (Cmd-U)** to add `opticalCenter` (dynamics)
and `stemUpSE` / `stemDownNW` / split stem anchors (noteheads). See
[`docs/ANCHORS.md`](../docs/ANCHORS.md).

### Install

Use the packages from [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases):

| Package | Purpose |
|---|---|
| `SMuFL-Glyphs.pkg` | Install the classification tables |
| `SMuFL-Glyphs-Uninstall.pkg` | Remove them |
| `SMuFL-Metadata.pkg` | Install the exporter plugin |
| `SMuFL-Metadata-Uninstall.pkg` | Remove it |

Quit Glyphs completely (Cmd-Q) and reopen. The first launch of an unsigned
package is blocked by macOS; the steps and manual install are in
[`release/README.md`](../release/README.en.md).
`release/pkg/` and `release/manual/` are local build outputs from
`./install/build-release.sh`; they are not in Git.

## Exporter

Runs from the Glyphs 4 Script menu and writes the SMuFL font metadata JSON:
`fontName`, `fontVersion`, `designSize`, `sizeRange`, `engravingDefaults`,
`glyphAdvanceWidths`, `glyphsWithAnchors`, `glyphBBoxes`,
`glyphsWithAlternates`, `ligatures`, `sets`, `optionalGlyphs`. It does not
modify the `.glyphs` project.

Download `SMuFL-Metadata.pkg` from
[Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases), or build locally
and double-click `release/pkg/SMuFL-Metadata.pkg`. You can also copy
`release/manual/SMuFL Metadata/SMuFL Metadata.glyphsPlugin` into
`~/Library/Application Support/Glyphs 4/Plugins/`.
See [`plugin/README.md`](../plugin/README.md).

## Rebuild

```bash
python3 tools/build_all.py
./install/build-release.sh
```

Standard library only. Sidebar structure lives in
[`data/layout/legacy.json`](../data/layout/legacy.json); anchor rules in
[`data/layout/anchors.json`](../data/layout/anchors.json). See
[`docs/BUILD.en.md`](../docs/BUILD.en.md).

## Documentation

- [Anchors](../docs/ANCHORS.en.md)
- [Build](../docs/BUILD.en.md)
- [Provenance](../docs/PROVENANCE.en.md)
- [Licensing](../docs/LICENSING.en.md)

## License

Apache-2.0, see [`LICENSE`](../LICENSE). Third-party notices in [`NOTICE`](../NOTICE):
SMuFL (FSA), GlyphsSDK (Apache-2.0), Bravura reference data (OFL-1.1), Naruto
icons (© YH & Kiyoaki).

## Credits

[SMuFL](https://www.w3.org/community/music-notation/),
[GlyphsSDK](https://github.com/schriftgestalt/GlyphsSDK),
[Bravura](https://github.com/steinbergmedia/bravura), Naruto music font
(sidebar icons).
