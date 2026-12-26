# SMuFL Glyphs 手動インストール

> 中国語版を優先します。[中文](README.md) · [English](README.en.md)

このフォルダには分類表、アイコン、フィルタが入っています。書き出しプラグインは隣の `SMuFL Metadata/` にあります。

## インストール

1. ⌘Q で Glyphs を完全に終了します。
2. Finder で ⇧⌘G を押し、`~/Library/Application Support/Glyphs 4/` に移動します。
3. 同名のファイルがあれば Glyphs のフォルダ外にバックアップし、下の構成に従って 1 ファイルずつコピーします。足りないフォルダは作成し、既存のフォルダの他のファイルは残してください。
4. Glyphs を開き直します。

```text
Glyphs 4/
├── Filters/
│   └── CustomFilterSMuFL.plist
├── Info/
│   ├── GlyphData-SMuFL.xml
│   ├── Groups-SMuFL.plist
│   └── Icons/  （このパッケージの SVG ファイル 13 個）
└── SMuFL Licenses/
    ├── LICENSE
    ├── LICENSE-OFL-1.1.txt
    └── NOTICE
```

## 使い方

- サイドバーに `SMuFL Glyphs` と `SMuFL Common Glyphs` が表示されます。
- 起動ウィンドウには 5 つのプリセットがあります。グリフには名前と Unicode が付いています。アウトラインは空なので、自分で描いてください。
- アウトラインを描いたらグリフを選択して **Glyph → Set Anchors（⌘U）** を実行します。アンカーの位置は目安です。実際の形に合わせて微調整してください。

## アンインストール

Glyphs を終了し、上に示したファイルだけを取り除きます。アイコンは名前と内容が配布版に一致するものだけが対象です。他のファイルやフォルダは残し、必要に応じてバックアップを復元してください。

## トラブルシューティング

- **サイドバーに何も出ない**　XML と plist が `Glyphs 4/Info/` 直下にあるか、`Info/` が二重になっていないかを確認します。
- **Invalid filter in sidebar**　`Filters/CustomFilterSMuFL.plist` を一度フォルダの外へ移動して試してください。
- **起動時にエラー**　コピーしたファイルを一度取り出し、XML や plist を誤って編集していないか確認します。
