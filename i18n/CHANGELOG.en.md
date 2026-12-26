# Changelog

> Chinese is the primary language. [中文](../CHANGELOG.md) · [日本語](CHANGELOG.ja.md)

## 1.1.1 — 2026-12-26

- Added the missing `Tuplets Supplement` range and corrected the Turkish and Wyschnegradsky accidental labels to 53-EDO and 72-EDO respectively. [sidebar.json](../data/layout/sidebar.json) is now the layout source. Builds keep an identical `legacy.json` during the transition.
- The exporter reads simple OpenType class substitutions and warns when it cannot determine a unique ligature sequence. Glyph notes still supply `description`.
- Added 222 `alternateCodepoint` entries and warnings for conflicting assignments. The exporter reuses codepoint lookups and measurements within each run.
- Recognizes optional glyph suffixes such as `.ss01`, preserves set types beyond the draft list with a warning, and skips stale `metadataSource` targets when codepoints no longer match the font.
- The exporter checks the final `cutOut*` coordinates against valid bounding boxes and flags empty or out-of-bounds rectangles without moving anchors.
- Installers back up replaced and removed files. Uninstallers keep modified icons. Updated the getting started, installation and configuration guides in Chinese, English and Japanese.

## 1.1.0 — 2026-10-27

### Exporter

- `fontVersion` now zero-pads the minor part to three digits (`1 + 5` → `1.005`).
- Canonical and alias glyphs without Unicode now export bbox and advance width.
- `wedgeArmStrokeWidth` is no longer rounded to whole font units.
- Manual-anchor validation no longer rescans the whole font for every entry.
- Fixed the case check for `uniXXXX` names.

### Documentation

- Plugin README now documents configuration: `SMuFL Design Size` /
  `SMuFL Size Range`, their units, examples and precedence, plus the config
  file keys.
- Added glyph-naming guidance; Reload Scripts now mentions holding Option.
- The config example uses English comments.

### Data

- Refreshed to `a86fde4e`: NBSPs in three Sagittal descriptions replaced with
  regular spaces.

### License

- Bravura's OFL text now uses the actual copyright notice, not the blank
  template.

## 1.0.1 — 2026-10-22

### Classification tables

- `SMuFL Common Glyphs` is now 916 glyphs:
  - `Staff Structure` is split into Staff Brackets and Staff Dividers;
  - Note Clusters (40) and Extended Stein-Zimmermann Accidentals (13) are
    removed.
- The README lists the categories in the order the sidebar actually shows
  them (Common first).

No functional changes.

## 1.0.0 — 2026-10-20

### Classification tables

- Generated from the official SMuFL 1.5 (draft) metadata (`w3c-cg/smufl`,
  commit `f9d12b2`): `GlyphData-SMuFL.xml` (2,940 glyphs) and
  `Groups-SMuFL.plist`.
- Sidebar: `SMuFL Glyphs` (Classes A-Z 85 + Ranges A-Z 132) and
  `SMuFL Common Glyphs` (12 groups, 969 glyphs).
- `Ornaments & Lines` contains Trills, Arpeggios, Glissando and Combining
  Strokes.
- Five startup-window presets: `SMuFL Common Glyphs`, `SMuFL Glyphs`, `Clefs`,
  `Time Signatures`, `Notes & Rests`.
- Glyphs sort by Unicode codepoint; the two digit-leading names get a
  Glyphs-safe spelling.
- Three custom filters (Core / Optional / Unicode Music Symbols).
- Group structure lives in `data/layout/legacy.json` (names and range/class
  references only).

### Anchors

- Applied by Cmd-U.
- 1,016 glyphs carry anchors:
  - `data/layout/anchors.glyphs.json`: per-glyph anchors normalized from
    Bravura 1.482 `glyphsWithAnchors` / `glyphBBoxes` (586 glyphs);
  - `data/layout/anchors.json`: per-range fallbacks (Dynamics, noteheads,
    accidentals, multi-segment lines).

### Exporter

- Writes the SMuFL font metadata JSON: `engravingDefaults`,
  `glyphAdvanceWidths`, `glyphsWithAnchors`, `glyphBBoxes`,
  `glyphsWithAlternates`, `ligatures`, `sets`, `optionalGlyphs`.
- Plugin and script share the same export core.

### Release

- `release/pkg/`: four packages — `SMuFL Glyphs`, `SMuFL Metadata` and their
  `Uninstall` counterparts.
- `release/manual/`: manual install files for both components.
- Built with `./install/build-release.sh`.

### Project

- Build, verify and release scripts; 13 icons from the Naruto font.
- Apache-2.0; Bravura reference data is OFL-1.1.
