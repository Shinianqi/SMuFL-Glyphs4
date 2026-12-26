# 元数据导出器

> 中文为准。[English](README.en.md) · [日本語](README.ja.md)

从 Glyphs 4 的当前工程生成 SMuFL 字体元数据 JSON。

## 两种用法

**A. 插件（推荐）**

按 ⌘Q 退出 Glyphs。从 [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) 下载并安装 `SMuFL-Metadata.pkg`，或运行 `./install/build-release.sh` 后双击 `release/pkg/SMuFL-Metadata.pkg`。

手动安装时，从解压后的 `manual/SMuFL Metadata/` 或本地构建的 `release/manual/SMuFL Metadata/` 中取出 `SMuFL Metadata.glyphsPlugin`，复制到以下目录。

```text
~/Library/Application Support/Glyphs 4/Plugins/
```

pkg 未签名，首次打开的处理步骤见 [`release/README.md`](../release/README.md)。

重启 Glyphs 后，**Script** 菜单里会多出 `Export SMuFL Metadata…`。

**B. 脚本**

将以下四个文件直接复制到 `~/Library/Application Support/Glyphs 4/Scripts/`，放在同一层目录。

```text
plugin/smufl_metadata_exporter.py
data/generated/smufl_glyphnames.json
plugin/smufl_optional_reference.json
plugin/smufl_sets_template.json
```

后两个文件提供可选字形参考数据和样式集模板。按住 Option 选择 **Script → Reload Scripts**（⌘⌥⇧Y），或重启 Glyphs，再选择 **Script → Export SMuFL Metadata JSON**。

两种方式都需要 Glyphs 使用的 Python 能导入 PyObjC。若缺少，请核对 Python 路径后运行 [`install_pyobjc.command`](install_pyobjc.command)，也可参考其中的手动命令。安装后按 ⌘Q 退出 Glyphs，再重新打开。

## 输出

在保存对话框中选择位置。默认文件名为 `<字体名>.json`，默认目录是工程所在文件夹，未保存的工程则使用桌面。成功后不另弹提示，请在 Glyphs 的 **Macro Window** 查看输出路径、所用母版和警告。

导出器每次只读取一个母版，默认为第一个。按制谱字体的比例，一间等于 `UPM / 4` 个字体单位。例如 UPM 为 1,000 时，一间为 250 个单位。若工程采用其他比例，请先核对尺寸。

| 字段 | 来源 | 默认 |
|---|---|---|
| `fontName` / `fontVersion` | 字体信息，可覆盖 | 必填 |
| `designSize` / `sizeRange` | 配置或 Glyphs 自定义参数 | 可选 |
| `engravingDefaults` | 从轮廓/节点测量（最多 29 项） | 自动 |
| `glyphAdvanceWidths` | `layer.width / (upm/4)` | 开 |
| `glyphsWithAnchors` | 母版层的 SMuFL 锚点 | 开 |
| `glyphBBoxes` | `layer.bounds / (upm/4)` | 开 |
| `glyphsWithAlternates` | `salt` / `ssNN` / `cvNN` | 开 |
| `ligatures` | `liga` / `dlig` / `clig` / `rlig` | 开 |
| `sets` | `ssNN` + `smufl_sets_template.json` | 开 |
| `optionalGlyphs` | U+F400–U+F8FF | 开 |

导出器先校验数据，再以原子方式写入，不修改 `.glyphs` 工程。重新导出到同一路径会替换旧 JSON。要保留手动调整，请把它们写入配置文件。

### 可选字形的说明

为了方便在 Glyphs 里直接撰写可选字形的说明，导出器会优先用字形备注（`glyph.note`）填写 `optionalGlyphs` 中的 `description`。去掉首尾空白后，内容为空或与字形名相同时会查找其他来源。备注也可能出现在连字和样式集的说明中。**分享 JSON 前，请检查这些备注里有无内部工作记录。**

## OpenType 特性支持范围

导出器解析简单的 `sub … by …` 和 `sub … from …`，包括能明确配对的字形类。遇到上下文替换、无法展开的字形类、存在歧义的连字或还没有生成代码的自动特性，请查看 **Macro Window** 中的跳过记录。必要时先在 Glyphs 中更新特性代码。

如果指定了 `metadataSource`，只有在某一整段（`glyphsWithAlternates`、`ligatures` 或 `sets`）没有解析结果时，导出器才会读取旧 JSON 的对应段。若目标字形已删除或改用其他码位，导出器会跳过该条并提示。请自行核对保留下来的连字组成和样式集含义。

## 字形命名

工程中建议使用 SMuFL 规范名（如 `gClef`），并核对对应的 Unicode（U+E050）。Glyphs 可据此生成生产名称 `uniE050`。导出器不会改名。自定义名称可通过 `glyphNameAliases` 指定对应的规范名。

对于 `uni266F`、`u1D11E` 等通用名称，导出器也会查找 SMuFL 的 `alternateCodepoint`。多个码位必须指向同一字形。若主码位和兼容码位分配给两个独立字形，优先采用主码位字形的度量。连字、替代字形和样式集的目标仍须有实际的 SMuFL 码位。

## 配置

不建配置文件、不加自定义参数也能正常导出。只有想覆盖自动测量值、指定母版、
补充别名或手动锚点、关闭某些输出字段时，才用下面两种方式。

### Glyphs 自定义参数

在 **Font Info → Font → Custom Parameters** 中按需添加以下参数。

| 参数 | 值 | 单位 |
|---|---|---|
| `SMuFL Design Size` | 单个正整数 | decipoint（1/720 英寸），`120` = 12 pt |
| `SMuFL Size Range` | 两个正整数，可写成 `80, 480` 或 `80 480` | decipoint，`80, 480` = 8–48 pt |

如果所有来源都没有提供值，导出器会省略对应的 `designSize` 或 `sizeRange`。

### 配置文件

将 [`smufl-config.example.json`](smufl-config.example.json) 复制到工程所在文件夹，把工程文件名末尾的 `.glyphs` 换成 `.smufl-config.json` 作为配置文件名。

```text
Naruto.glyphs          → Naruto.smufl-config.json
Naruto-Regular.glyphs  → Naruto-Regular.smufl-config.json
```

只保留需要的键。设置环境变量 `SMUFL_CONFIG_PATH` 可以指定其他配置文件。

| 键 | 作用 | 单位 / 示例 |
|---|---|---|
| `fontName` | 覆盖家族名 | `"Naruto"` |
| `fontVersion` | 覆盖版本号 | `1.234` |
| `designSize` | 覆盖优化字号 | decipoint，`120` |
| `sizeRange` | 覆盖字号范围 | `[80, 480]` |
| `master` | 多母版时指定读哪个 | 名称或 ID，`"Regular"` |
| `metadataSource` | 指定旧 JSON 作为回退 | 相对 `.glyphs` 的路径 |
| `engravingDefaults` | 单项覆盖测量值或文本字体 | staff space，`textFontFamily` 是数组 |
| `setsTemplate` | 覆盖 `ssNN` 的 type/description | 见示例 |
| `glyphNameAliases` | 自定义名映射到 SMuFL 名 | `{"myFlat": "accidentalFlat"}` |
| `glyphsWithAnchors` | 手动补/改锚点 | staff space，`[x, y]` |
| `include*` | 关闭某些输出段 | `false` 即不输出 |
| `_comment` | 说明文字 | 导出器忽略 |

导出器按以下顺序读取 `designSize` 和 `sizeRange`。

```
配置文件 > Glyphs 自定义参数 > metadataSource > 不输出
```

配置中留 `null` 时，会继续查找下一项。

### 为自己的字体设置样式集

内置模板沿用 Bravura 的 `ssNN` 编号。如果你的 `ss01` 用来切换直符尾，可以在配置文件中这样覆盖。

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

`setsTemplate` 只定义类型和说明，成员来自工程里的替换规则。某个特性没有代码时，导出器也会尝试按可选字形名的后缀（如 `gClef.ss01`）识别成员。请逐项核对自己字体中各组的含义。

[SMuFL 1.5 草案](https://github.com/w3c-cg/smufl/blob/7704220/mdbook/src/specification/sets.md)列出了五种 `type`。Bravura 模板的 `ss06` 至 `ss10` 使用了额外的类型。导出器保留这些值，并在报告中提示 `set-type-extension`，便于检查下游应用能否识别。

### 手动锚点

在 `glyphsWithAnchors` 中手动指定的坐标以间为单位，覆盖同名字形的同名锚点。请按实际轮廓检查 [`cutOut*` 的位置](../docs/ANCHORS.md)。

## 日志

导出器默认把诊断信息写到 `~/Library/Logs/SMuFLMetadataExporter.log`，其中可能
包含 Python 路径、工程路径和输出路径。启动 Glyphs 前设置 `SMUFL_DEBUG_LOG=0`
可以关闭导出器自身的诊断日志。插件的加载和菜单日志仍会写入同一个文件。

## 数据文件

| 文件 | 作用 | 许可 |
|---|---|---|
| `smufl_metadata_exporter.py` | 导出核心 | Apache-2.0 |
| `data/generated/smufl_glyphnames.json` | 规范字形名/码位/描述/classes | Apache-2.0 + SMuFL 署名 |
| `smufl_optional_reference.json` | 可选字形的描述/classes 参考 | **OFL-1.1** |
| `smufl_sets_template.json` | `ssNN` 样式集模板 | **OFL-1.1** |

也可以用环境变量 `SMUFL_GLYPHNAMES_PATH` 指向官方 `glyphnames.json`。该文件不含 class 成员信息，替代字形无法从中继承基础字形的 class。

## 测试

```bash
cd plugin
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

单元测试使用模拟的 Glyphs 对象，无需安装 Glyphs。另见[真实字体的无界面验证](tests/README.md)。

## 与 Glyphs 的字形名差异

Glyphs 不接受以数字开头的字形名，因此数据表采用以下拼写。

```text
4stringTabClef -> fourStringTabClef
6stringTabClef -> sixStringTabClef
```

导出器会在内部把这两个名字映射回 SMuFL 规范名，输出 JSON 里仍然是规范名。
`unicode` / `production` 不受影响。

## 许可

导出器本体 Apache-2.0。插件启动器（`bundle/Contents/MacOS/`）来自
GlyphsSDK，Apache-2.0。两个参考 JSON 是 OFL-1.1，不要把它们的版权头改掉。
见仓库根目录的 [`NOTICE`](../NOTICE)。
