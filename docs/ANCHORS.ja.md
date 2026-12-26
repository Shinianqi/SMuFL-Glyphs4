# アンカー

> 中国語版を優先します。[中文](ANCHORS.md) · [English](ANCHORS.en.md)

## 使い方

グリフを作成しただけではアンカーは付きません。アウトラインを描いたら、必要なグリフを選択し、**Glyph → Set Anchors（⌘U）** を実行します。テンプレートで設定されるのは**初期位置**です。実際の形に合わせて一つずつ確認してください。

![Glyphs でアンカーを設定する手順](images/anchors.gif)

- 符頭の `stemUpSE` と `stemDownNW` は、符幹が符頭に接する位置に合わせます。
- 強弱記号の `opticalCenter` は、符頭の下に置いて見た目の中心が揃うか確認します。
- 変化記号の `cutOut*` は、隣の記号を入れられるバウンディングボックスの隅の余白を示します。和音の前に変化記号を複数並べて、衝突がないか確認してください。

### cutOut の確認

例えば `cutOutNE` は、右上の余白に取った長方形の**左下の頂点**を示します。バウンディングボックスの右辺や上辺に置くと、長方形の幅か高さがゼロになります。長方形にアウトラインが入り込まない範囲でアンカーを左下へ移動します。余白が取れない場合は、そのアンカーを削除できます。

対応する有効な `glyphBBoxes` がある場合、[書き出しプラグイン](../plugin/README.ja.md)は面積がゼロの切り欠きやバウンディングボックスの外に明らかにはみ出した `cutOut*` について、**Macro Window** に警告をまとめて表示します。警告が出ても座標は変わらず、書き出しは続行されます。設定ファイルで指定したアンカーも含め、実際のアウトラインとの位置関係はご自身で確認してください。

## データ

| ファイル | 内容 |
|---|---|
| [`data/layout/anchors.glyphs.json`](../data/layout/anchors.glyphs.json) | グリフごとのアンカー。Bravura 1.482 の `glyphsWithAnchors` と `glyphBBoxes` を式に正規化。586 グリフ |
| [`data/layout/anchors.json`](../data/layout/anchors.json) | range 単位のフォールバック。Dynamics、音符類、変化記号、Multi-segment lines |

グリフごとのデータが優先され、無い場合だけ range ルールを使います。現在 1,016 グリフにアンカーが定義されており、`stemUpSE`、`stemDownNW`、`splitStem*`、`cutOut*`、
`noteheadOrigin`、`opticalCenter`、`repeatOffset`、`graceNoteSlash*` などを
カバーしています。

グリフごとの座標は Bravura の staff space 値を各グリフのバウンディングボックスに対して
`minX/centerX/maxX` と `minY/centerY/maxY/baseline` に量子化した近似値です。
必要に応じて手で調整してください。

## テンプレートの書式

`GlyphData` の `anchors` 属性は位置付きのアンカーをサポートします。

```xml
<glyph name="dynamicMezzo" category="SMuFL" anchors="opticalCenter@centerX;baseline"/>
```

書式は `名前@x式;y式` で、カンマ区切りで複数指定できます。

| 変数 | 意味 |
|---|---|
| `minX` / `maxX` / `width` / `centerX` | 水平 |
| `minY` / `maxY` / `height` / `centerY` | 垂直 |
| `baseline` / `ascender` / `descender` / `xHeight` / `capHeight` | 垂直メトリクス |

## テンプレートの編集

- 個別のグリフは `anchors.glyphs.json` の `glyphs` で編集します。
- 範囲ごとの初期値は `anchors.json` の `rules` で編集します。`ranges` は
  `data/upstream/ranges.json` のキーを使います。

```bash
python3 tools/build_all.py
```
