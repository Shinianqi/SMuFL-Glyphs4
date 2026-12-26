# 锚点

> 中文为准。[English](ANCHORS.en.md) · [日本語](ANCHORS.ja.md)

## 用法

新建字形时，Glyphs 不会自动添加锚点。画好轮廓后，选中需要锚点的字形，执行 **Glyph → Set Anchors（⌘U）**。模板给出的是**初始位置**，请按实际轮廓逐一检查。

![在 Glyphs 中添加锚点](images/anchors.gif)

- 符头的 `stemUpSE` 和 `stemDownNW` 应落在符干与符头衔接的位置。
- 力度记号的 `opticalCenter` 用于视觉对齐，可将力度记号放在符头下方检查。
- 变音记号的 `cutOut*` 标记包围盒角落里可以让相邻符号利用的空白。请检查和弦前多个变音记号并排时是否会相撞。

### 如何检查 cutOut

以 `cutOutNE` 为例。它标出右上角空白矩形的**左下角**。如果锚点落在包围盒的右边或上边，矩形的宽或高就为零。向左下方移动锚点，确保矩形内没有轮廓。如果该角没有可用的空白，可以删掉这个锚点。

[导出器](../plugin/README.md)有对应的有效 `glyphBBoxes` 数据时，会在 **Macro Window** 中汇总面积为零或明显超出包围盒的 `cutOut*` 警告。警告不会中止导出或改变坐标。检查不涉及矩形内的实际轮廓，手动配置的锚点也要自行核对。

## 数据来源

| 文件 | 内容 |
|---|---|
| [`data/layout/anchors.glyphs.json`](../data/layout/anchors.glyphs.json) | 逐字形锚点从 Bravura 1.482 的 `glyphsWithAnchors` + `glyphBBoxes` 归一化为表达式，586 个字形 |
| [`data/layout/anchors.json`](../data/layout/anchors.json) | 为力度记号、音符类、变音记号和分段线条等提供按 range 设置的默认值 |

生成时优先用逐字形数据，没有才用 range 规则。当前共为 1,016 个字形定义了锚点，覆盖
`stemUpSE`、`stemDownNW`、`splitStem*`、`cutOut*`、`noteheadOrigin`、
`opticalCenter`、`repeatOffset`、`graceNoteSlash*` 等。

逐字形坐标是从 Bravura 的 staff space 坐标按字形包围盒归一化到 `minX/centerX/maxX` 和
`minY/centerY/maxY/baseline` 得到的，属于近似值，需要时手动微调。

## 模板语法

`GlyphData` 的 `anchors` 属性可为锚点指定初始位置。

```xml
<glyph name="dynamicMezzo" category="SMuFL" anchors="opticalCenter@centerX;baseline"/>
```

语法是 `名字@x表达式;y表达式`，逗号分隔多个。下表列出了可用的变量。

| 变量 | 含义 |
|---|---|
| `minX` / `maxX` / `width` / `centerX` | 水平 |
| `minY` / `maxY` / `height` / `centerY` | 垂直 |
| `baseline` / `ascender` / `descender` / `xHeight` / `capHeight` | 垂直度量 |

## 修改模板

- 为单个字形修改 `anchors.glyphs.json` 的 `glyphs` 条目。
- 要调整整组的默认值，请修改 `anchors.json` 的 `rules`。`ranges` 使用 `data/upstream/ranges.json` 的键。

```bash
python3 tools/build_all.py
```
