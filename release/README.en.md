# Release packages

> Chinese is the primary language. [中文](README.md) · [日本語](README.ja.md)

Download either or both components from [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases).

| Component | Install | Uninstall |
|---|---|---|
| Classification tables, icons and filters | `SMuFL-Glyphs.pkg` | `SMuFL-Glyphs-Uninstall.pkg` |
| Metadata exporter plugin | `SMuFL-Metadata.pkg` | `SMuFL-Metadata-Uninstall.pkg` |

## Install or uninstall

Quit Glyphs completely (Cmd-Q), double-click the appropriate package and follow the installer. Reopen Glyphs when it finishes.

The installer writes to the logged-in user's `~/Library/Application Support/Glyphs 4/`.
If a Glyphs 3 folder already exists, installing or removing the tables affects that folder too.
The tables have not been tested in Glyphs 3. The exporter requires Glyphs 4.

### Unsigned packages

If macOS says it cannot verify a package, first check that you trust the download source.

1. Click **Done**.
2. Open **System Settings → Privacy & Security** and scroll to **Security**.
3. Find the blocked package and click **Open Anyway**.
4. Confirm with Touch ID or your password, then click **Open Anyway** again.

### Backups and recovery

Starting with 1.1.1, the packages and the development script `install.sh` move replaced or removed files into a separate backup for each operation. They preserve the original folder layout.

```text
~/Library/Application Support/SMuFL for Glyphs/Backups/<timestamp-random suffix>/Glyphs 4/
```

The uninstaller keeps icons whose contents differ from the shipped copies. The installer stops if it encounters a symbolic link in a destination path.
To restore files, quit Glyphs, find the backup by date and copy individual files back into place.
Uninstalling does not automatically restore previous versions. Delete backups when you no longer need them.

If an upgrade reports `Permission denied`, select the affected folder in Finder and press Cmd-I. Check **Sharing & Permissions** for read and write access for your account. Limit any permission changes to that folder to protect other fonts and plugins.

## Manual installation

Download the attachment ending in `-manual.zip`, unzip it and follow the README in
`manual/SMuFL Glyphs/` or `manual/SMuFL Metadata/`. Back up any files with matching names before you copy.
Licenses and notices are in `SMuFL Licenses/` for the tables and in `Contents/Resources/` inside the plugin.

Running `./install/build-release.sh` locally generates `release/pkg/` and `release/manual/`. Git excludes both directories.
