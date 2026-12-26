# SMuFL Metadata 手動インストール

> 中国語版を優先します。[中文](README.md) · [English](README.en.md)

メタデータ書き出しプラグインは Glyphs 4 専用です。分類表は隣の `SMuFL Glyphs/` にあります。

## プラグインのインストール

1. ⌘Q で Glyphs を完全に終了します。
2. Finder で ⇧⌘G を押し、`~/Library/Application Support/Glyphs 4/Plugins/` に移動します。同名のプラグインがあれば、Glyphs のフォルダ外へ移してバックアップします。
3. `SMuFL Metadata.glyphsPlugin` を丸ごとコピーし、Glyphs を開き直します。

## 使い方

1. `.glyphs` プロジェクトを開き、**Script → Export SMuFL Metadata…** を選びます。
2. 保存先を選びます。既定ではプロジェクトと同じ場所に `<フォント名>.json` として保存します。
3. **Window → Macro Window** で実行レポートを確認します。出力項目はプロジェクトの内容と設定によって変わります。`.glyphs` ファイルは変更されません。

設定が必要な場合は、プロジェクトの隣に `smufl-config.example.json` を `<プロジェクトファイル名>.smufl-config.json` としてコピーしてください。すべてのキーは任意です。`ssNN` を使う場合は Bravura のテンプレートが自分のデザインに合うか確認し、必要に応じて `setsTemplate` を変更します。

## スクリプト版を使う場合

プラグインかスクリプトのどちらかを選びます。スクリプトを使うには、Finder でプラグインを右クリックし、「パッケージの内容を表示」から `Contents/Resources/` を開きます。同名のファイルをバックアップしてから、次の 4 ファイルをまとめて `~/Library/Application Support/Glyphs 4/Scripts/` にコピーします。

```text
smufl_metadata_exporter.py
smufl_glyphnames.json
smufl_optional_reference.json
smufl_sets_template.json
```

Option キーを押しながら **Script → Reload Scripts**（⌘⌥⇧Y）を選ぶか、Glyphs を再起動します。メニュー項目は **Export SMuFL Metadata JSON** です。再配布の際は `Contents/Resources/` のライセンスと著作権表示も同梱してください。

## アンインストール

Glyphs を終了し、`Plugins/` から `SMuFL Metadata.glyphsPlugin` を取り除きます。スクリプト版の場合は `Scripts/` にコピーした 4 ファイルだけを取り除きます。必要に応じてバックアップを復元してください。

## 必要なもの

Glyphs が使う Python に PyObjC が必要です。見つからない場合は、`install_pyobjc.command` が同じ Python を選んでいることを確認し、実行するかファイル内の手順で手動インストールします。完了後に ⌘Q で Glyphs を終了して開き直してください。
