# SMuFL Metadata manual installation

> Chinese is the primary language. [中文](README.md) · [日本語](README.ja.md)

The metadata exporter requires Glyphs 4. The classification tables are in the adjacent `SMuFL Glyphs/` folder.

## Install the plugin

1. Quit Glyphs completely (Cmd-Q).
2. In Finder, press Shift-Cmd-G and go to `~/Library/Application Support/Glyphs 4/Plugins/`. If a plugin with the same name exists, move it outside the Glyphs folder as a backup.
3. Copy the entire `SMuFL Metadata.glyphsPlugin` bundle into the folder and reopen Glyphs.

## Usage

1. Open a `.glyphs` project and choose **Script → Export SMuFL Metadata…**.
2. Choose a destination. The default is `<font name>.json` next to the project.
3. Check the report in **Window → Macro Window**. Output fields depend on the project and configuration. Exporting leaves the `.glyphs` project unchanged.

To customize the export, copy `smufl-config.example.json` to `<project file name>.smufl-config.json` next to the project. All keys are optional. If you use `ssNN` stylistic sets, check that the Bravura template describes your designs and adjust `setsTemplate` as needed.

## Using the script instead

Choose either the plugin or the script. To use the script, right-click the plugin in Finder, choose **Show Package Contents** and open `Contents/Resources/`. Back up any files with matching names, then copy all four files below into `~/Library/Application Support/Glyphs 4/Scripts/`.

```text
smufl_metadata_exporter.py
smufl_glyphnames.json
smufl_optional_reference.json
smufl_sets_template.json
```

Hold Option and choose **Script → Reload Scripts** (Cmd-Opt-Shift-Y), or restart Glyphs. The script menu entry is **Export SMuFL Metadata JSON**. Keep the licenses and notices from `Contents/Resources/` with any redistribution.

## Uninstall

Quit Glyphs and remove `SMuFL Metadata.glyphsPlugin` from `Plugins/`. If you chose the script, remove only the four files you copied into `Scripts/`. Restore your own backups if needed.

## Requirements

The Python interpreter used by Glyphs needs PyObjC. If it is missing, check that `install_pyobjc.command` selects that interpreter before running it or following the manual steps inside. Quit Glyphs (Cmd-Q) and reopen it.
