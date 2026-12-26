# コントリビュート

> 中国語版を優先します。[中文](../CONTRIBUTING.md) · [English](CONTRIBUTING.en.md)

## データ

`data/generated/` は生成物です。手で編集せず、次のいずれかを変更して再生成します。

| 内容 | ファイル |
|---|---|
| グループ、プリセット | `data/layout/sidebar.json` |
| アンカーのルール | `data/layout/anchors.json`、`anchors.glyphs.json` |
| アイコン | `icons/` |
| 生成ロジック | `tools/build_*.py` |

```bash
python3 tools/build_all.py
```

`data/generated/` と `data/layout/legacy.json` の変更もコミットしてください。後者は旧ツール向けに自動生成されるため、編集は `sidebar.json` で行います。

## SMuFL データの更新

SMuFL の新しいバージョンが出たら、`data/upstream/` を新しい tag または commit
に更新して再生成します。

```bash
python3 tools/fetch_upstream.py --ref <tag-or-commit>
python3 tools/build_all.py
```

SSL 証明書エラーが出た場合は [`docs/BUILD.ja.md`](../docs/BUILD.ja.md) を参照してください。

## コード

- Python 3.9+、標準ライブラリのみ。
- テスト:

```bash
cd plugin
SMUFL_EXPORTER_NO_MAIN=1 python3 -m unittest discover -s tests -v
```

## コミットしないもの

`build/`、`release/pkg/`、`release/manual/`、`__pycache__`、`.DS_Store`。
