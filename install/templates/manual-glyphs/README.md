# SMuFL Glyphs 手动安装

> 中文为准。[English](README.en.md) · [日本語](README.ja.md)

本目录含分类表、图标和筛选器。元数据导出插件在相邻的 `SMuFL Metadata/` 目录。

## 安装

1. 按 ⌘Q 完全退出 Glyphs。
2. 在访达中按 ⇧⌘G，前往 `~/Library/Application Support/Glyphs 4/`。
3. 先将同名文件备份到 Glyphs 目录外，再按下面的结构逐个复制本包的文件。缺少的目录可自行创建。请保留已有目录中的其他文件。
4. 重新打开 Glyphs。

```text
Glyphs 4/
├── Filters/
│   └── CustomFilterSMuFL.plist
├── Info/
│   ├── GlyphData-SMuFL.xml
│   ├── Groups-SMuFL.plist
│   └── Icons/  （本包的 13 个 SVG 文件）
└── SMuFL Licenses/
    ├── LICENSE
    ├── LICENSE-OFL-1.1.txt
    └── NOTICE
```

## 使用

- 侧边栏出现 `SMuFL Glyphs` 和 `SMuFL Common Glyphs`。
- 启动窗口有 5 个预设。新字形已有名称和 Unicode 码位，轮廓留空，供你绘制。
- 画好轮廓后选中字形，执行 **Glyph → Set Anchors（⌘U）**。锚点位置是近似值，请按实际轮廓微调。

## 卸载

退出 Glyphs，对照本包逐个移出上面列出的文件。图标只移出与本包名称和内容都相同的文件。保留其他文件和目录，按需恢复自己的备份。

## 常见问题

- **侧边栏没有出现**　确认 XML 和 plist 在 `Glyphs 4/Info/` 下，检查是否多套了一层 `Info/`。
- **提示 `Invalid filter in sidebar`**　先将 `Filters/CustomFilterSMuFL.plist` 移出再试。
- **Glyphs 启动报错**　移出刚复制的文件，确认 XML 和 plist 没被编辑器改坏。
