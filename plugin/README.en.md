# Metadata exporter

> Chinese is the primary language. [中文](README.md) · [日本語](README.ja.md)

Generates the SMuFL font metadata JSON from the current Glyphs 4 project.

## Installation

**A. Plugin (recommended)**

Quit Glyphs with ⌘Q. Download and install `SMuFL-Metadata.pkg` from [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases), or run `./install/build-release.sh` and double-click `release/pkg/SMuFL-Metadata.pkg`.

For a manual installation, find `SMuFL Metadata.glyphsPlugin` in the extracted `manual/SMuFL Metadata/` folder or the local build under `release/manual/SMuFL Metadata/`. Copy the plugin to the following folder.

```text
~/Library/Application Support/Glyphs 4/Plugins/
```

The package is unsigned. First-launch instructions are in
[`release/README.en.md`](../release/README.en.md).

Restart Glyphs. **Script → Export SMuFL Metadata…** appears in the menu.

**B. Script**

Copy these four files from the repository into `~/Library/Application Support/Glyphs 4/Scripts/`. Place all four side by side.

```text
plugin/smufl_metadata_exporter.py
data/generated/smufl_glyphnames.json
plugin/smufl_optional_reference.json
plugin/smufl_sets_template.json
```

The last two files supply optional glyph reference data and stylistic set templates. Hold Option and choose **Script → Reload Scripts** (⌘⌥⇧Y), or restart Glyphs. Run **Script → Export SMuFL Metadata JSON**.

Both methods require PyObjC in the Python environment used by Glyphs. If it is missing, check the Python path and run [`install_pyobjc.command`](install_pyobjc.command) or use the manual command in that file. Quit Glyphs with ⌘Q and reopen it.

## Output

Choose the destination in the save dialog. It suggests `<font name>.json` in the project folder or on the Desktop for an unsaved project. On success there is no second dialog. Check the **Macro Window** in Glyphs for the output path, master and warnings.

The exporter reads one master at a time, defaulting to the first. It assumes the scaling used by scoring fonts, with `UPM / 4` font units per staff space. At 1,000 UPM, one staff space is 250 units. Check the measurements if your project uses another scale.

| Field | Source | Default |
|---|---|---|
| `fontName` / `fontVersion` | font info, overridable | required |
| `designSize` / `sizeRange` | config or Glyphs custom parameters | optional |
| `engravingDefaults` | measured from outlines/nodes (up to 29 values) | auto |
| `glyphAdvanceWidths` | `layer.width / (upm/4)` | on |
| `glyphsWithAnchors` | SMuFL anchors of the master layer | on |
| `glyphBBoxes` | `layer.bounds / (upm/4)` | on |
| `glyphsWithAlternates` | `salt` / `ssNN` / `cvNN` | on |
| `ligatures` | `liga` / `dlig` / `clig` / `rlig` | on |
| `sets` | `ssNN` + `smufl_sets_template.json` | on |
| `optionalGlyphs` | U+F400–U+F8FF | on |

The exporter validates the data and writes the file atomically. It leaves the `.glyphs` project unchanged. Exporting to the same path replaces the previous JSON. Keep any manual adjustments in the configuration file.

### Optional glyph descriptions

You can write an optional glyph’s description directly in its Glyphs note (`glyph.note`). The exporter uses it first for `description` in `optionalGlyphs`. It checks other sources if the trimmed note is empty or matches the glyph name. The description can also appear in ligatures and stylistic sets. **Check these notes for private working comments before sharing the JSON.**

## OpenType feature coverage

The exporter reads simple `sub … by …` and `sub … from …` rules, including glyph classes with unambiguous mappings. Check the **Macro Window** for skipped contextual substitutions, unresolved classes, ambiguous ligatures and automatic features with no generated code. Update the feature code in Glyphs first if needed.

With `metadataSource` set, the exporter reads a previous `glyphsWithAlternates`, `ligatures` or `sets` section only if it derived no entries for that entire section. It skips removed or re-encoded target glyphs with a warning. Check that the remaining ligature components and set descriptions still apply.

## Glyph names

Use canonical SMuFL names such as `gClef` and verify the corresponding Unicode assignment (U+E050). Glyphs can derive the production name `uniE050` from that value. The exporter leaves glyph names unchanged. Use `glyphNameAliases` to map custom names to canonical names.

For generic names such as `uni266F` and `u1D11E`, the exporter also checks SMuFL’s `alternateCodepoint`. Multiple codepoints must identify the same glyph. If separate glyphs carry the primary and alternate codepoints, the primary glyph supplies the metrics. Targets in ligatures, alternates and sets still require an assigned SMuFL codepoint.

## Configuration

The exporter works without a config file or custom parameters.

Use the two options below only when you want to override measured values, pick
a master, add aliases or manual anchors, or turn off parts of the output.

### Glyphs custom parameters

Add either parameter in **Font Info → Font → Custom Parameters**.

| Parameter | Value | Unit |
|---|---|---|
| `SMuFL Design Size` | one positive integer | decipoints (1/720 inch), `120` = 12 pt |
| `SMuFL Size Range` | two positive integers, e.g. `80, 480` or `80 480` | decipoints, `80, 480` = 8–48 pt |

The exporter omits `designSize` or `sizeRange` if no source provides the value.

### Configuration file

Copy [`smufl-config.example.json`](smufl-config.example.json) into the project folder. For the copy’s name, replace the project filename’s `.glyphs` extension with `.smufl-config.json`.

```text
Naruto.glyphs          → Naruto.smufl-config.json
Naruto-Regular.glyphs  → Naruto-Regular.smufl-config.json
```

Keep only the keys you need. Set `SMUFL_CONFIG_PATH` to use a different configuration file.

| Key | Purpose | Unit / example |
|---|---|---|
| `fontName` | override the family name | `"Naruto"` |
| `fontVersion` | override the version | `1.234` |
| `designSize` | override the design size | decipoints, `120` |
| `sizeRange` | override the size range | `[80, 480]` |
| `master` | pick a master when there are several | name or ID, `"Regular"` |
| `metadataSource` | fall back to an existing JSON | path relative to the `.glyphs` file |
| `engravingDefaults` | override individual measurements or the text font | staff spaces, `textFontFamily` is an array |
| `setsTemplate` | override `ssNN` type/description | see the example |
| `glyphNameAliases` | map custom names to SMuFL names | `{"myFlat": "accidentalFlat"}` |
| `glyphsWithAnchors` | add or override anchors | staff spaces, `[x, y]` |
| `include*` | switch output sections off | `false` omits the section |
| `_comment` | free-form note | ignored by the exporter |

The exporter checks sources for `designSize` and `sizeRange` in this order.

```
config file > Glyphs custom parameters > metadataSource > omitted
```

A `null` value lets the exporter check the next source.

### Customize a stylistic set

The bundled template follows Bravura’s `ssNN` numbering. If your font uses `ss01` for straight flags, add this override to your configuration.

```json
{
  "setsTemplate": {
    "ss01": {
      "type": "flagsStraight",
      "description": "Straight flags"
    }
  }
}
```

`setsTemplate` supplies the type and description. The project’s substitution rules determine the members. When a feature has no code, the exporter can also infer members from optional glyph suffixes such as `gClef.ss01`. Check that each tag describes the set in your font.

The [SMuFL 1.5 draft](https://github.com/w3c-cg/smufl/blob/7704220/mdbook/src/specification/sets.md) lists five `type` values. Bravura’s `ss06` through `ss10` use additional types. The exporter preserves these values and reports `set-type-extension` so you can check support in consuming applications.

### Manual anchors

Manual entries in `glyphsWithAnchors` use staff spaces and override matching anchors on the same glyph. Check [`cutOut*` positions](../docs/ANCHORS.en.md) against the outlines.

## Logging

The exporter writes diagnostic messages to `~/Library/Logs/SMuFLMetadataExporter.log`
by default. They may include Python paths, project paths and output paths. Set
`SMUFL_DEBUG_LOG=0` before starting Glyphs to disable the exporter's own
diagnostics. The plugin's load and menu messages still go to the same file.

## Data files

| File | Purpose | License |
|---|---|---|
| `smufl_metadata_exporter.py` | export core | Apache-2.0 |
| `data/generated/smufl_glyphnames.json` | canonical names/codepoints/descriptions/classes | Apache-2.0 + SMuFL notice |
| `smufl_optional_reference.json` | reference descriptions/classes for optional glyphs | **OFL-1.1** |
| `smufl_sets_template.json` | `ssNN` stylistic set template | **OFL-1.1** |

You can point `SMUFL_GLYPHNAMES_PATH` at the official `glyphnames.json`. That file lacks class membership data, so alternates cannot inherit their base glyph’s classes from it.

## Tests

```bash
cd plugin
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

The unit tests use mock objects and run without Glyphs. See [headless checks with a real font](tests/README.en.md).

## Glyph name differences

Glyphs does not accept glyph names that start with a digit. The tables use these spellings.

```text
4stringTabClef -> fourStringTabClef
6stringTabClef -> sixStringTabClef
```

The exporter maps them back to the canonical SMuFL names internally. The
output JSON always uses the canonical names. `unicode` / `production` are
unaffected.

## License

The exporter is Apache-2.0. The plugin launcher (`bundle/Contents/MacOS/`)
comes from GlyphsSDK, Apache-2.0. The two reference JSON files are OFL-1.1.
Do not remove their copyright headers. See the repository [`NOTICE`](../NOTICE).
