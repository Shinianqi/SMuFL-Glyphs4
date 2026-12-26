# SMuFL for Glyphs 4

> 中国語版を原文とします。[中文](../README.md) · [English](README.en.md)

macOS 版 Glyphs 4 向けの SMuFL 分類表とメタデータ書き出しプラグインです。分類表では SMuFL 1.5 草案の公式メタデータに基づいて空のグリフを作成できます。プラグインは編集中のフォントから SMuFL メタデータを JSON 形式で書き出します。それぞれ単独でも使えます。

本プロジェクトの Glyphs 4 用書き出しスクリプトは、SMuFL 公式リポジトリの [`scripts/glyphsapp`](https://github.com/w3c-cg/smufl/tree/gh-pages/scripts/glyphsapp) に取り込まれました。

誰もが、複雑な仕様や技術に足を取られることなく、自分の描きたい記号に集中できますように。

## インストール

[Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) から必要なパッケージをダウンロードします。⌘Q で Glyphs を終了し、インストール後にもう一度起動してください。

| コンポーネント | インストール | アンインストール |
|---|---|---|
| 分類表 | `SMuFL-Glyphs.pkg` | `SMuFL-Glyphs-Uninstall.pkg` |
| 書き出しプラグイン | `SMuFL-Metadata.pkg` | `SMuFL-Metadata-Uninstall.pkg` |

パッケージは未署名です。macOS によってブロックされる場合や手動でインストールする場合は、[インストールガイド](../release/README.ja.md)をご覧ください。
Glyphs 3 のフォルダがある場合、分類表のインストールとアンインストールはそちらにも適用されます。Glyphs 3 での動作は未検証です。書き出しプラグインは Glyphs 4 専用です。

## はじめに

1. **グリフを作成する**　分類表のインストール後、起動ウィンドウで **SMuFL** を選び、グリフの事前作成を有効にして、必要なグループにチェックを入れます。グリフ名とコードポイントが設定され、**アウトラインは空の状態**で作成されます。
2. **アンカーを設定する**　アウトラインを描いたら、アンカーが必要なグリフを選択して **Glyph → Set Anchors（⌘U）** を実行します。符幹の接続位置、強弱記号の視覚的な中心、変化記号の `cutOut*` など、[アンカー](../docs/ANCHORS.ja.md)の位置を実際の形に合わせて調整します。
3. **メタデータを書き出す**　プラグインのインストール後、フォントを開いて **Script → Export SMuFL Metadata…** を選び、JSON の保存先を指定します。`.glyphs` ファイルは変更されません。実行レポートは **Macro Window** で確認できます。詳しくは[書き出しガイド](../plugin/README.ja.md)をご覧ください。

## 分類表

起動ウィンドウには `SMuFL Common Glyphs`（916 個）、`SMuFL Glyphs`（全 2,940 個）、`Clefs`（61 個）、`Time Signatures`（32 個）、`Notes & Rests`（172 個）の 5 つのプリセットがあります。各グループのグリフは Unicode コードポイント順に並びます。

![起動ウィンドウで SMuFL を選択すると表示される 5 つのプリセット](../docs/images/startup.png)

サイドバーでは、よく使うグリフを 12 グループにまとめています。全グリフを探すには、85 のクラス（Classes）または 132 の範囲（Ranges）を使います。

![サイドバーの SMuFL Common Glyphs と SMuFL Glyphs](../docs/images/sidebar.png)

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

## 書き出しプラグイン

プロジェクトの内容と設定に応じて、次の項目を書き出します。楽譜作成用フォントでは、五線の 1 間（隣り合う線の中心間の距離）を `UPM / 4` として換算します。

`fontName`、`fontVersion`、`designSize`、`sizeRange`、`engravingDefaults`、
`glyphAdvanceWidths`、`glyphsWithAnchors`、`glyphBBoxes`、`glyphsWithAlternates`、
`ligatures`、`sets`、`optionalGlyphs`。

## 再ビルド

```bash
python3 tools/build_all.py
./install/build-release.sh
```

データ生成には Python の標準ライブラリだけを使います。パッケージの作成には macOS が必要です。生成される `release/pkg/` と `release/manual/` は Git に含まれません。

[`data/layout/sidebar.json`](../data/layout/sidebar.json) に、グループ名、range と class への参照、一部のグループで個別に選んだグリフの一覧（`list`）を記載しています。
移行期間中は既存のリンクを維持するため、同じ構造の `legacy.json` を自動生成します。新しいツールでは `sidebar.json` を参照してください。
アンカーのルールは [`data/layout/anchors.json`](../data/layout/anchors.json) にあります。

## ドキュメント

- [インストールとアンインストール](../release/README.ja.md)
- [書き出しプラグイン](../plugin/README.ja.md)
- [アンカー](../docs/ANCHORS.ja.md)
- [ビルド](../docs/BUILD.ja.md)
- [出所](../docs/PROVENANCE.ja.md)
- [ライセンス](../docs/LICENSING.ja.md)

## ライセンス

Apache-2.0（[`LICENSE`](../LICENSE)）。第三者の著作物については [`NOTICE`](../NOTICE) を参照してください。
SMuFL（FSA）、GlyphsSDK（Apache-2.0）、Bravura 参照データ（OFL-1.1）、
Naruto アイコン（© YH & Kiyoaki）。

## クレジット

[SMuFL](https://www.w3.org/community/music-notation/)、
[GlyphsSDK](https://github.com/schriftgestalt/GlyphsSDK)、
[Bravura](https://github.com/steinbergmedia/bravura)、Naruto 音楽フォント
（サイドバーのアイコン）。
