# SMuFL for Glyphs 4

> 中国語版を優先します。本日本語版は中国語版からの翻訳です。[中文](../README.md) · [English](README.en.md)

Glyphs 4 は macOS アプリです。本リポジトリはその SMuFL 分類表とフォントメタデータ書き出しプラグインを提供します。データは SMuFL 1.5（draft）の公式メタデータに基づいています。インストーラは Glyphs 3 のフォルダ構成にも対応します。

本プロジェクトの Glyphs 4 用スクリプトは SMuFL 公式リポジトリの [`scripts/glyphsapp`](https://github.com/w3c-cg/smufl/tree/gh-pages/scripts/glyphsapp) に統合されました。

誰もが、複雑な仕様や技術に足を取られることなく、自分の描きたい記号に集中できますように。

## スクリーンショット

起動ウィンドウ（5 つのプリセット）:

![起動ウィンドウ](../docs/images/startup.png)

サイドバー（2 つの分類）:

![サイドバー](../docs/images/sidebar.png)

## 分類表

| 項目 | 数 |
|---|---|
| グリフ | 2,940 |
| classes | 85 |
| ranges | 132 |
| サイドバー分類 | `SMuFL Common Glyphs`、`SMuFL Glyphs` |
| 起動ウィンドウの項目 | 5 |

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

起動ウィンドウ：`SMuFL Common Glyphs`（916）、`SMuFL Glyphs`（2,940）、
`Clefs`（61）、`Time Signatures`（32）、`Notes & Rests`（172）。
グリフは Unicode コードポイント順に並びます。

### インストール

[Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) の pkg を使います。署名されていないため初回起動は macOS に
ブロックされます。手順と手動インストールは
[`release/README.ja.md`](../release/README.ja.md) を参照してください。
`release/pkg/` と `release/manual/` は `./install/build-release.sh` が生成するローカルの
ビルド成果物で、Git には含まれません。

## 書き出しプラグイン

Glyphs 4 の Script メニューから実行し、SMuFL のフォントメタデータ JSON を出力します。
`.glyphs` ファイルは変更しません。

出力項目：`fontName`、`fontVersion`、`designSize`、`sizeRange`、
`engravingDefaults`、`glyphAdvanceWidths`、`glyphsWithAnchors`、`glyphBBoxes`、
`glyphsWithAlternates`、`ligatures`、`sets`、`optionalGlyphs`。

設定は [`plugin/README.md`](../plugin/README.md) を参照してください。

## 再ビルド

```bash
python3 tools/build_all.py
```

Python 標準ライブラリのみ使用します。サイドバー構成は
[`data/layout/legacy.json`](../data/layout/legacy.json)、アンカールールは
[`data/layout/anchors.json`](../data/layout/anchors.json) にあります。
詳しくは [`docs/BUILD.ja.md`](../docs/BUILD.ja.md)。

## ドキュメント

- [アンカー](../docs/ANCHORS.ja.md)
- [ビルド](../docs/BUILD.ja.md)
- [出所](../docs/PROVENANCE.ja.md)
- [ライセンス](../docs/LICENSING.ja.md)

## ライセンス

Apache-2.0（[`LICENSE`](../LICENSE)）。第三者への表示は [`NOTICE`](../NOTICE)：
SMuFL（FSA）、GlyphsSDK（Apache-2.0）、Bravura 参照データ（OFL-1.1）、
Naruto アイコン（© YH & Kiyoaki）。

## クレジット

[SMuFL](https://www.w3.org/community/music-notation/)、
[GlyphsSDK](https://github.com/schriftgestalt/GlyphsSDK)、
[Bravura](https://github.com/steinbergmedia/bravura)、Naruto 音楽フォント
（サイドバーのアイコン）。
