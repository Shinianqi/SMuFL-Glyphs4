# テスト

> 中国語版を優先します。[中文](README.md) · [English](README.en.md)

## 1. 単体テスト（Glyphs のインストール不要）

```bash
cd plugin  # リポジトリのルートから実行
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

テストは Glyphs 4 のオブジェクトモデルの小さなモック
（`font.masters`、`glyph.layerForId_()`、`layer.anchors`、`anchor.position`、
`layer.bounds`、`layer.width`、`font.features` など）を注入します。
PyObjC も Glyphs も不要です。

`SMUFL_EXPORTER_NO_MAIN=1` は、インポート時に Glyphs のメニュー項目を
実行しないようにするためのものです。

次の動作をテストします。

- 主コードポイントと代替コードポイント、競合、書き出しごとのキャッシュ
- グリフクラス、曖昧な合字、メモからの説明、`cutOut` の検証
- staff space の換算（UPM 1000 / 2048）
- 正規名、別名、Unicode フォールバック、推測しないこと
- 複数マスターの扱い
- 任意グリフ、classes、description
- `salt` / `ssNN` 代替字形、`ssNN` スタイルセット、`liga` リガチャ
- `engravingDefaults` / `designSize` / `sizeRange` と `metadataSource`
- BBox / advance width の有効・無効
- 新フィールドの検証、NaN、重複、未知のキー
- アトミック書き込み、再実行、失敗時に上書きしないこと
- Script メニュー項目のシミュレーション

## 2. 実フォントでの任意のヘッドレス実行（Glyphs 4 + PyObjC）

```bash
python3 -m venv .venv
.venv/bin/pip install pyobjc-framework-Cocoa

.venv/bin/python tests/headless_glyphs4.py \
  "/path/to/YourFont.glyphs" \
  /tmp/YourFont.json \
  --report /tmp/YourFont_report.txt
```

このツールは `GlyphsApp` のインポート時に、フレームワークにない `GSApplication` などのクラスをスタブに置き換えます。
`GSFont`、`GSGlyph`、`GSLayer`、`GSAnchor`、`layer.bounds` などは GlyphsCore 4.2
の実クラスです。フォントは読み取り専用で開き、保存はしません。

上記の仮想環境は単独テスト専用です。プラグインやスクリプトの利用時には、Glyphs で選択した Python で `objc` と `AppKit` をインポートできるか確認してください。[書き出しガイド](../README.ja.md)もご覧ください。

## 3. サンプル

サンプルフォントは同梱していません。確認する場合は、自分のプロジェクトで
上記のヘッドレスコマンドを実行してください。
