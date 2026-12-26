# SMuFL for Glyphs 4

> Translated from the Chinese original. [中文](../README.md) · [日本語](README.ja.md)

SMuFL tools for Glyphs 4 on macOS. The classification tables create empty glyphs using the official SMuFL 1.5 draft metadata. The exporter plugin generates SMuFL font metadata JSON from the open project. You can use either tool on its own.

The official SMuFL repository now includes this project’s Glyphs 4 export script in [`scripts/glyphsapp`](https://github.com/w3c-cg/smufl/tree/gh-pages/scripts/glyphsapp).

Everyone should be able to focus fully on the symbols they want to draw, without getting held up by specs and technical details.

## Installation

Download the packages you need from [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases). Quit Glyphs with ⌘Q before installing and reopen it afterwards.

| Component | Install | Uninstall |
|---|---|---|
| Classification tables | `SMuFL-Glyphs.pkg` | `SMuFL-Glyphs-Uninstall.pkg` |
| Metadata exporter | `SMuFL-Metadata.pkg` | `SMuFL-Metadata-Uninstall.pkg` |

The packages are unsigned. See the [installation guide](../release/README.en.md) if macOS blocks a package or you prefer to install manually.
Installing or removing the tables also affects an existing Glyphs 3 folder. The tables have not been tested in Glyphs 3. The exporter requires Glyphs 4.

## Getting started

1. **Create glyphs.** With the tables installed, select **SMuFL** in the startup window, enable glyph creation and choose your groups. The new glyphs have names and code points. **You draw the outlines.**
2. **Set anchors.** Once you have drawn the outlines, select the glyphs that need anchors and choose **Glyph → Set Anchors (⌘U)**. Adjust the [anchors](../docs/ANCHORS.en.md) to fit your design, especially stem attachments, optical centers for dynamics and `cutOut*` points for accidentals.
3. **Export metadata.** With the plugin installed, open the font, choose **Script → Export SMuFL Metadata…** and select where to save the JSON. The exporter leaves the `.glyphs` project unchanged. Read the report in **Macro Window**. See the [exporter guide](../plugin/README.en.md) for options.

## Classification tables

Each of the five startup presets lists glyphs in Unicode code point order. Choose from `SMuFL Common Glyphs` (916), `SMuFL Glyphs` (all 2,940), `Clefs` (61), `Time Signatures` (32) and `Notes & Rests` (172).

![Five presets with SMuFL selected in the startup window](../docs/images/startup.png)

The sidebar groups common glyphs into 12 categories. Browse the full collection by 85 classes or 132 ranges.

![SMuFL Common Glyphs and SMuFL Glyphs in the sidebar](../docs/images/sidebar.png)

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

## Exporter

The fields below depend on the project and configuration. For scoring fonts, the exporter takes one staff space (the distance between the centers of adjacent staff lines) to be `UPM / 4`.

`fontName`, `fontVersion`, `designSize`, `sizeRange`, `engravingDefaults`,
`glyphAdvanceWidths`, `glyphsWithAnchors`, `glyphBBoxes`, `glyphsWithAlternates`,
`ligatures`, `sets`, `optionalGlyphs`.

## Rebuild

```bash
python3 tools/build_all.py
./install/build-release.sh
```

Data generation uses only the Python standard library. Packaging requires macOS. The local build outputs `release/pkg/` and `release/manual/` are excluded from Git.

[`data/layout/sidebar.json`](../data/layout/sidebar.json) defines group names, range and class references, and a few hand-picked glyph lists (`list`).
The build also generates `legacy.json` as a copy of `sidebar.json` to keep old links working during the transition. New tools should read `sidebar.json`.
See [`data/layout/anchors.json`](../data/layout/anchors.json) for anchor rules.

## Documentation

- [Installation and removal](../release/README.en.md)
- [Exporter](../plugin/README.en.md)
- [Anchors](../docs/ANCHORS.en.md)
- [Build](../docs/BUILD.en.md)
- [Provenance](../docs/PROVENANCE.en.md)
- [Licensing](../docs/LICENSING.en.md)

## License

Apache-2.0, see [`LICENSE`](../LICENSE). [`NOTICE`](../NOTICE) credits
SMuFL (FSA), GlyphsSDK (Apache-2.0), Bravura reference data (OFL-1.1), Naruto
icons (© YH & Kiyoaki).

## Credits

[SMuFL](https://www.w3.org/community/music-notation/),
[GlyphsSDK](https://github.com/schriftgestalt/GlyphsSDK),
[Bravura](https://github.com/steinbergmedia/bravura), Naruto music font
(sidebar icons).
