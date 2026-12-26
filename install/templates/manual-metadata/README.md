# SMuFL Metadata 手动安装

> 中文为准。[English](README.en.md) · [日本語](README.ja.md)

元数据导出插件适用于 Glyphs 4。分类表在相邻的 `SMuFL Glyphs/` 目录。

## 安装插件

1. 按 ⌘Q 完全退出 Glyphs。
2. 在访达中按 ⇧⌘G，前往 `~/Library/Application Support/Glyphs 4/Plugins/`。如有同名插件，先将它移到 Glyphs 目录外备份。
3. 复制整个 `SMuFL Metadata.glyphsPlugin`，重新打开 Glyphs。

## 使用

1. 打开一个 `.glyphs` 工程，选择 **Script → Export SMuFL Metadata…**。
2. 在保存面板选择输出位置，默认是工程同目录的 `<字体名>.json`。
3. 在 **Window → Macro Window** 查看运行报告。输出字段取决于工程内容和配置，导出器不会修改 `.glyphs` 工程。

如需配置，把 `smufl-config.example.json` 复制成工程旁边的 `<工程文件名>.smufl-config.json`。所有键都是可选的。使用 `ssNN` 样式集时，请核对 Bravura 模板是否符合字体设计，按需设置 `setsTemplate`。

## 改用脚本

插件和脚本任选一种。要使用脚本，在访达中右击插件，选择「显示包内容」，打开 `Contents/Resources/`。先备份同名文件，再将以下四个文件一起复制到 `~/Library/Application Support/Glyphs 4/Scripts/`。

```text
smufl_metadata_exporter.py
smufl_glyphnames.json
smufl_optional_reference.json
smufl_sets_template.json
```

按住 Option 选择 **Script → Reload Scripts**（⌘⌥⇧Y），或重启 Glyphs。脚本菜单项为 **Export SMuFL Metadata JSON**。许可和署名也在插件的 `Contents/Resources/` 中，再分发时请保留。

## 卸载

退出 Glyphs，移出 `Plugins/` 下的 `SMuFL Metadata.glyphsPlugin`。如使用脚本，则只移出 `Scripts/` 下本次复制的四个文件。按需恢复自己的备份。

## 依赖

Glyphs 使用的 Python 需要能导入 PyObjC。如果缺少，请确认 `install_pyobjc.command` 选择的是同一个 Python，再运行该命令或按其中的步骤手动安装。完成后按 ⌘Q 重启 Glyphs。
