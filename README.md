# SMuFL for Glyphs 4

> 文档以中文为准。[English](i18n/README.en.md) · [日本語](i18n/README.ja.md)

Glyphs 4（macOS）用的 SMuFL 分类表和字体元数据导出插件。分类表按 SMuFL 1.5 草案的官方数据预创建空字形，插件从当前工程导出 SMuFL 字体元数据 JSON。两者可以单独使用。

本项目的 Glyphs 4 导出脚本已经并入 SMuFL 官方仓库的 [`scripts/glyphsapp`](https://github.com/w3c-cg/smufl/tree/gh-pages/scripts/glyphsapp)。

愿每个人都能专心、全心投入自己真正想画的符号，不被复杂的规范和技术绊住手脚。

## 安装

从 [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) 下载所需的安装包，按 ⌘Q 完全退出 Glyphs，安装后重新打开。

| 组件 | 安装 | 卸载 |
|---|---|---|
| 分类表 | `SMuFL-Glyphs.pkg` | `SMuFL-Glyphs-Uninstall.pkg` |
| 元数据导出插件 | `SMuFL-Metadata.pkg` | `SMuFL-Metadata-Uninstall.pkg` |

安装包未签名。若 macOS 拦截，或想手动安装，请看[安装指南](release/README.md)。
如果已有 Glyphs 3 目录，安装和卸载分类表时也会处理该目录。分类表在 Glyphs 3 中的使用效果未经验证。导出插件仅支持 Glyphs 4。

## 第一次使用

1. **创建字形**　安装分类表后，在启动窗口选择 **SMuFL**，打开「预创建字形」，勾选需要的分组。新字形已有名称和码位，**轮廓留空，供你绘制**。
2. **设置锚点**　画好轮廓后，选中需要锚点的字形，执行 **Glyph → Set Anchors（⌘U）**。按实际轮廓微调符干连接点、力度记号的视觉中心和变音记号的 `cutOut*` 等[锚点](docs/ANCHORS.md)。
3. **导出元数据**　安装插件后，打开字体工程，选择 **Script → Export SMuFL Metadata…**，确认 JSON 的保存位置。导出器不会修改 `.glyphs` 工程。运行报告见 **Macro Window**。详见[导出器使用与配置](plugin/README.md)。

## 分类表

启动窗口提供 5 个预设，字形按 Unicode 码位排序。可选 `SMuFL Common Glyphs`（916 个）、`SMuFL Glyphs`（全部 2,940 个）、`Clefs`（61 个）、`Time Signatures`（32 个）和 `Notes & Rests`（172 个）。

![启动窗口中选中 SMuFL 后的五个预设](docs/images/startup.png)

侧边栏将常用字形分为 12 组。完整分类可按 85 个 class 或 132 个 range 浏览。

![侧边栏中的 SMuFL Common Glyphs 和 SMuFL Glyphs](docs/images/sidebar.png)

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

## 导出器

导出器按制谱字体的比例换算尺寸，五线谱的一间（相邻两条谱线的中心距）等于 `UPM / 4` 个字体单位。实际输出的字段取决于工程内容和配置。

`fontName`、`fontVersion`、`designSize`、`sizeRange`、`engravingDefaults`、
`glyphAdvanceWidths`、`glyphsWithAnchors`、`glyphBBoxes`、`glyphsWithAlternates`、
`ligatures`、`sets`、`optionalGlyphs`。

## 重建

```bash
python3 tools/build_all.py
./install/build-release.sh
```

数据生成只用 Python 标准库。打包需要 macOS，生成的 `release/pkg/` 和 `release/manual/` 不在 Git 中。

侧边栏布局在 [`data/layout/sidebar.json`](data/layout/sidebar.json)，含分组名、range/class 引用和少量手动指定的字形列表（`list`）。
`legacy.json` 是自动生成的同结构副本，保留旧链接以便逐步迁移。新工具请读取 `sidebar.json`。
锚点规则见 [`data/layout/anchors.json`](data/layout/anchors.json)。

## 文档

- [安装与卸载](release/README.md)
- [导出器](plugin/README.md)
- [锚点](docs/ANCHORS.md)
- [构建](docs/BUILD.md)
- [来源](docs/PROVENANCE.md)
- [许可](docs/LICENSING.md)

## 许可

Apache-2.0，见 [`LICENSE`](LICENSE)。第三方署名见 [`NOTICE`](NOTICE)，包括
SMuFL 规范（FSA）、GlyphsSDK（Apache-2.0）、Bravura 参考数据（OFL-1.1）、
Naruto 图标（© YH & Kiyoaki）。

## 致谢

[SMuFL](https://www.w3.org/community/music-notation/)、
[GlyphsSDK](https://github.com/schriftgestalt/GlyphsSDK)、
[Bravura](https://github.com/steinbergmedia/bravura)、
Naruto 音乐字体（侧边栏图标）。
