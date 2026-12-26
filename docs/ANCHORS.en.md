# Anchors

> Chinese is the primary language. [中文](ANCHORS.md) · [日本語](ANCHORS.ja.md)

## Using anchors

New glyphs start without anchors. Once you have drawn the outlines, select the glyphs that need anchors and choose **Glyph → Set Anchors (⌘U)**. The template supplies **starting positions**. Check each one against the outline.

![Setting anchors in Glyphs](images/anchors.gif)

- Position `stemUpSE` and `stemDownNW` where the stems meet the notehead.
- Check `opticalCenter` by placing the dynamic below a notehead and judging the visual alignment.
- The `cutOut*` points mark empty corners of the bounding box that neighboring symbols can occupy. Test a chord with several accidentals to check for collisions.

### Checking cut-outs

For example, `cutOutNE` marks the **bottom left** corner of the empty rectangle at the top right. Putting the anchor on the right or top edge of the bounding box leaves a rectangle of zero width or height. Move it down and left, keeping the rectangle clear of the outline. If the corner has no usable space, remove that anchor.

When valid `glyphBBoxes` data is available for the glyph, the [exporter](../plugin/README.en.md) summarizes warnings in the **Macro Window** for zero-area cut-outs or points clearly outside the bounding box. These warnings leave coordinates unchanged and allow export to continue. Check the actual outline yourself, including any anchors set in the configuration file.

## Sources

| File | Content |
|---|---|
| [`data/layout/anchors.glyphs.json`](../data/layout/anchors.glyphs.json) | Initial positions for 586 glyphs, derived from Bravura 1.482 `glyphsWithAnchors` and `glyphBBoxes` |
| [`data/layout/anchors.json`](../data/layout/anchors.json) | Fallback rules for dynamics, noteheads, accidentals, multi-segment lines |

Range rules apply only when a glyph has no individual entry. The templates define anchors for 1,016 glyphs, covering `stemUpSE`, `stemDownNW`, `splitStem*`, `cutOut*`,
`noteheadOrigin`, `opticalCenter`, `repeatOffset`, `graceNoteSlash*` and more.

Individual positions use Bravura’s staff-space coordinates rounded to
`minX/centerX/maxX` and `minY/centerY/maxY/baseline` relative to each glyph's
bounding box. They are approximations. Adjust by hand when needed.

## Template syntax

The `anchors` attribute of `GlyphData` sets initial anchor positions.

```xml
<glyph name="dynamicMezzo" category="SMuFL" anchors="opticalCenter@centerX;baseline"/>
```

The syntax is `name@x-expression;y-expression`, with commas between anchors.

| Variable | Meaning |
|---|---|
| `minX` / `maxX` / `width` / `centerX` | horizontal |
| `minY` / `maxY` / `height` / `centerY` | vertical |
| `baseline` / `ascender` / `descender` / `xHeight` / `capHeight` | vertical metrics |

## Editing the templates

- For one glyph, edit its entry in `anchors.glyphs.json`.
- For an entire range, edit `rules` in `anchors.json`. Use `ranges` keys from
  `data/upstream/ranges.json`.

```bash
python3 tools/build_all.py
```
