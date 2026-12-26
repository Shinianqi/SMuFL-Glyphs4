# メタデータ書き出し

> 中国語版を優先します。[中文](README.md) · [English](README.en.md)

Glyphs 4 の現在のプロジェクトから SMuFL のフォントメタデータ JSON を生成します。

## インストール

**A. プラグイン（推奨）**

⌘Q で Glyphs を終了し、[Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) から `SMuFL-Metadata.pkg` をダウンロードしてインストールします。手元でビルドする場合は `./install/build-release.sh` を実行し、`release/pkg/SMuFL-Metadata.pkg` をダブルクリックしてください。

手動でインストールする場合は、解凍後の `manual/SMuFL Metadata/` またはビルド後の `release/manual/SMuFL Metadata/` にある `SMuFL Metadata.glyphsPlugin` を、次のフォルダにコピーします。

```text
~/Library/Application Support/Glyphs 4/Plugins/
```

pkg は署名されていないため、初回起動時の手順は
[`release/README.ja.md`](../release/README.ja.md) を参照してください。

Glyphs を再起動すると、**Script** メニューに `Export SMuFL Metadata…` が追加されます。

**B. スクリプト**

リポジトリ内の次の 4 ファイルを `~/Library/Application Support/Glyphs 4/Scripts/` にコピーします。サブフォルダは作らず、4 ファイルを同じ階層に置いてください。

```text
plugin/smufl_metadata_exporter.py
data/generated/smufl_glyphnames.json
plugin/smufl_optional_reference.json
plugin/smufl_sets_template.json
```

後ろの 2 ファイルには、任意グリフの参照データとスタイルセットのテンプレートが入っています。Option キーを押しながら **Script → Reload Scripts**（⌘⌥⇧Y）を選ぶか、Glyphs を再起動します。**Script → Export SMuFL Metadata JSON** で実行します。

どちらの方法でも、Glyphs が使用する Python 環境に PyObjC が必要です。未導入の場合は Python のパスを確認し、[`install_pyobjc.command`](install_pyobjc.command) またはその中の手動コマンドを実行してください。導入後は ⌘Q で Glyphs を終了し、再起動します。

## 出力

保存ダイアログで出力先を選びます。既定のファイル名は `<フォント名>.json`、保存先はプロジェクトと同じフォルダです。未保存のプロジェクトではデスクトップになります。成功時に完了ダイアログは表示されません。出力先、使用したマスター、警告は Glyphs の **Macro Window** で確認できます。

1 回の書き出しで読み取るマスターは 1 つで、既定では先頭のマスターを使います。楽譜作成用フォントの縮尺に合わせ、五線の 1 間を `UPM / 4` フォント単位として換算します。1,000 UPM なら 1 間は 250 単位です。異なる縮尺の場合は寸法を確認してください。

| フィールド | 由来 | 既定 |
|---|---|---|
| `fontName` / `fontVersion` | フォント情報（上書き可） | 必須 |
| `designSize` / `sizeRange` | 設定または Glyphs のカスタムパラメータ | 任意 |
| `engravingDefaults` | アウトライン/ノードから計測（最大 29 項目） | 自動 |
| `glyphAdvanceWidths` | `layer.width / (upm/4)` | 有効 |
| `glyphsWithAnchors` | マスター層の SMuFL アンカー | 有効 |
| `glyphBBoxes` | `layer.bounds / (upm/4)` | 有効 |
| `glyphsWithAlternates` | `salt` / `ssNN` / `cvNN` | 有効 |
| `ligatures` | `liga` / `dlig` / `clig` / `rlig` | 有効 |
| `sets` | `ssNN` + `smufl_sets_template.json` | 有効 |
| `optionalGlyphs` | U+F400–U+F8FF | 有効 |

データを検証してからファイルを一括で置き換えます。`.glyphs` ファイルは変更しません。同じ場所に同じ名前で書き出すと、以前の JSON は上書きされます。手動で調整した値を残すには設定ファイルに記入してください。

### 任意グリフの説明

Glyphs 上で任意グリフの説明を直接書けるように、グリフのメモ（`glyph.note`）を `optionalGlyphs` の `description` に優先して使います。前後の空白を除いたメモが空の場合やグリフ名と同じ場合は、ほかの参照先から説明を探します。合字やスタイルセットにも同じ説明が入ることがあります。**JSON を共有する前に、公開したくない作業メモが含まれていないか確認してください。**

## OpenType 機能の対応範囲

単純な `sub … by …` と `sub … from …` を解析します。対応関係が明確なグリフクラスも扱えます。文脈依存の置換、展開できないクラス、構成が一意に決まらない合字、コード未生成の自動機能など、処理を省略した項目は **Macro Window** で確認してください。必要に応じて先に Glyphs で機能のコードを更新します。

`metadataSource` を指定すると、`glyphsWithAlternates`、`ligatures`、`sets` のうち、解析結果が 1 件もない項目だけを既存の JSON から読み込みます。置換先のグリフが削除された場合やコードポイントが変わった場合は、警告してそのエントリを省きます。残った合字の構成やスタイルセットの説明が現在のフォントに合っているか確認してください。

## グリフ名

プロジェクトでは `gClef` などの SMuFL 正規名を使い、対応する Unicode（U+E050）を確認してください。Glyphs はこの値から出力用のグリフ名 `uniE050` を生成できます。書き出しプラグインはグリフ名を変更しません。独自の名前には `glyphNameAliases` で正規名を割り当てられます。

`uni266F` や `u1D11E` などの汎用名には、SMuFL の `alternateCodepoint` も参照します。複数のコードポイントがある場合は同じグリフを指す必要があります。主コードポイントと代替コードポイントが別々のグリフに割り当てられていれば、主コードポイント側のメトリクスを優先します。合字・異体字・スタイルセットの置換先には実際の SMuFL コードポイントが必要です。

## 設定

設定ファイルやカスタムパラメータがなくても書き出せます。

自動測定値を上書きしたい、マスターを指定したい、別名や手動アンカーを追加したい、
出力の一部を止めたい場合だけ、次の二つを使います。

### Glyphs のカスタムパラメータ

**Font Info → Font → Custom Parameters** に必要な項目を追加します。

| パラメータ | 値 | 単位 |
|---|---|---|
| `SMuFL Design Size` | 正の整数 1 つ | decipoint（1/720 インチ）。`120` = 12 pt |
| `SMuFL Size Range` | 正の整数 2 つ。`80, 480` または `80 480` | decipoint。`80, 480` = 8–48 pt |

どの参照先にも値がない場合、該当する `designSize` または `sizeRange` は省略されます。

### 設定ファイル

[`smufl-config.example.json`](smufl-config.example.json) をプロジェクトと同じフォルダにコピーします。プロジェクトのファイル名の末尾を `.glyphs` から `.smufl-config.json` に変えたものを、設定ファイルの名前にします。

```text
Naruto.glyphs          → Naruto.smufl-config.json
Naruto-Regular.glyphs  → Naruto-Regular.smufl-config.json
```

必要なキーだけを残してください。環境変数 `SMUFL_CONFIG_PATH` で別の設定ファイルを指定できます。

| キー | 用途 | 単位 / 例 |
|---|---|---|
| `fontName` | ファミリー名を上書き | `"Naruto"` |
| `fontVersion` | バージョンを上書き | `1.234` |
| `designSize` | 最適サイズを上書き | decipoint、`120` |
| `sizeRange` | サイズ範囲を上書き | `[80, 480]` |
| `master` | 複数マスターから選ぶ | 名前または ID、`"Regular"` |
| `metadataSource` | 既存 JSON をフォールバックに使う | `.glyphs` からの相対パス |
| `engravingDefaults` | 個別の測定値やテキストフォントを上書き | staff space。`textFontFamily` は配列 |
| `setsTemplate` | `ssNN` の type/description を上書き | 例を参照 |
| `glyphNameAliases` | 独自名を SMuFL 名へ対応づける | `{"myFlat": "accidentalFlat"}` |
| `glyphsWithAnchors` | アンカーを追加・上書き | staff space、`[x, y]` |
| `include*` | 出力セクションを止める | `false` で出力しない |
| `_comment` | 自由記述 | 書き出しでは無視 |

`designSize` と `sizeRange` の値は次の順に参照します。

```
設定ファイル > Glyphs のカスタムパラメータ > metadataSource > 出力しない
```

設定値が `null` の場合は、次の参照先を確認します。

### スタイルセットを自分のフォントに合わせる

付属のテンプレートは Bravura の `ssNN` の割り当てに従います。例えば、自分のフォントで `ss01` を直線的な符尾への切り替えに使う場合は、設定ファイルに次のように記述します。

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

`setsTemplate` では種類と説明を指定します。対象グリフはプロジェクトの置換規則から取得します。特性にコードがない場合は、`gClef.ss01` のような任意グリフ名の接尾辞からも推定します。各タグの説明が自分のフォントと合っているか確認してください。

[SMuFL 1.5 草案](https://github.com/w3c-cg/smufl/blob/7704220/mdbook/src/specification/sets.md)には 5 種類の `type` が記載されています。Bravura の `ss06`～`ss10` はこのほかの種類も使用します。書き出し時にはこれらの値を保持し、`set-type-extension` と表示します。利用先のアプリケーションで認識できるか確認してください。

### アンカーの手動設定

`glyphsWithAnchors` で手動指定する座標の単位は五線の間隔です。同じグリフの同名アンカーを上書きします。[`cutOut*` の位置](../docs/ANCHORS.ja.md)は実際のアウトラインに合わせて確認してください。

## ログ

書き出しプラグインは既定で `~/Library/Logs/SMuFLMetadataExporter.log` に診断情報を
書きます。Python のパス、プロジェクトのパス、出力パスが含まれることがあります。
Glyphs を起動する前に `SMUFL_DEBUG_LOG=0` を設定すると、書き出し側の診断ログを
止められます。プラグインの読み込みとメニューのログは同じファイルに残ります。

## データファイル

| ファイル | 用途 | ライセンス |
|---|---|---|
| `smufl_metadata_exporter.py` | 書き出し本体 | Apache-2.0 |
| `data/generated/smufl_glyphnames.json` | 正規名/コードポイント/説明/classes | Apache-2.0 + SMuFL 表示 |
| `smufl_optional_reference.json` | 任意グリフの説明/classes 参照 | **OFL-1.1** |
| `smufl_sets_template.json` | `ssNN` スタイルセットのテンプレート | **OFL-1.1** |

環境変数 `SMUFL_GLYPHNAMES_PATH` で公式の `glyphnames.json` を指定することもできます。このファイルにはクラス情報がないため、そこから異体字に元のグリフのクラスを引き継ぐことはできません。

## テスト

```bash
cd plugin
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

単体テストはモックを使うので、Glyphs のインストールは不要です。[実際のフォントを使ったヘッドレステスト](tests/README.ja.md)もご覧ください。

## Glyphs でのグリフ名の違い

Glyphs は数字で始まるグリフ名を受け付けないため、データ表では次の名前にしています。

```text
4stringTabClef -> fourStringTabClef
6stringTabClef -> sixStringTabClef
```

書き出し時に SMuFL の正規名へ戻すので、出力 JSON は正規名のままです。
`unicode` / `production` には影響しません。

## ライセンス

書き出し本体は Apache-2.0。プラグインのランチャー
（`bundle/Contents/MacOS/`）は GlyphsSDK 由来で Apache-2.0。参照用 JSON 2 件は
OFL-1.1 なので、著作権表示を消さないでください。詳細はリポジトリの [`NOTICE`](../NOTICE) を参照。
