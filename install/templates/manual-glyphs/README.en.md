# SMuFL Glyphs manual installation

> Chinese is the primary language. [中文](README.md) · [日本語](README.ja.md)

This folder contains the classification tables, icons and filters. The exporter is in the adjacent `SMuFL Metadata/` folder.

## Install

1. Quit Glyphs completely (Cmd-Q).
2. In Finder, press Shift-Cmd-G and go to `~/Library/Application Support/Glyphs 4/`.
3. Back up any files with matching names outside the Glyphs folder. Copy the files individually using the layout below. Create missing folders and keep the existing contents of shared folders.
4. Reopen Glyphs.

```text
Glyphs 4/
├── Filters/
│   └── CustomFilterSMuFL.plist
├── Info/
│   ├── GlyphData-SMuFL.xml
│   ├── Groups-SMuFL.plist
│   └── Icons/  (the 13 SVG files in this package)
└── SMuFL Licenses/
    ├── LICENSE
    ├── LICENSE-OFL-1.1.txt
    └── NOTICE
```

## Usage

- The sidebar shows `SMuFL Glyphs` and `SMuFL Common Glyphs`.
- The startup window offers five presets. They create empty glyphs with names and Unicode values, ready for your outlines.
- After drawing the outlines, select the glyphs and run **Glyph → Set Anchors (Cmd-U)**. Adjust the approximate anchor positions to fit your design.

## Uninstall

Quit Glyphs and remove only the files listed above. For icons, remove only those whose names and contents match the packaged files. Keep other files and folders intact. Restore your own backups as needed.

## Troubleshooting

- **Nothing in the sidebar** — Check that the XML and plist files are directly under `Glyphs 4/Info/`. Look for an extra nested `Info/` folder.
- **Invalid filter in sidebar** — Move `Filters/CustomFilterSMuFL.plist` out of the folder and try again.
- **Startup error** — Move the newly copied files out of the folder and check the XML and plist files for accidental edits.
