#!/bin/bash
# Use the same interpreter as Glyphs. To specify one explicitly, run
# PYTHON="/path/to/python3" ./install_pyobjc.command
# Manual equivalent: "/path/to/python3" -m pip install --user pyobjc-framework-Cocoa
set -u

PY="${PYTHON:-$(command -v python3 || true)}"
if [[ ! -f "$PY" || ! -x "$PY" ]]; then
    echo "找不到 Python。请用 PYTHON 指定 Glyphs 使用的解释器路径。"
    echo "Set PYTHON to the full path of the Python interpreter used by Glyphs."
    exit 1
fi

echo "请核对此路径是否与 Glyphs 中的 Python 一致。"
echo "Check that Glyphs uses this Python interpreter."
echo "  $PY"
"$PY" --version || exit 1
if "$PY" -c "import objc, AppKit" >/dev/null 2>&1; then
    echo "当前 Python 已能导入 PyObjC。PyObjC is already available."
    exit 0
fi

echo "将为当前用户安装 pyobjc-framework-Cocoa。"
read -r -p "Install pyobjc-framework-Cocoa for this user? [y/N] " reply || exit 1
case "$reply" in
    y|Y|yes|YES) ;;
    *) echo "已取消。Cancelled."; exit 0 ;;
esac

"$PY" -m pip install --user pyobjc-framework-Cocoa || exit 1
"$PY" -c "import objc, AppKit" || exit 1
echo "安装成功。请按 ⌘Q 完全退出 Glyphs 并重新打开。"
echo "Installed. Quit Glyphs with Cmd-Q and reopen it."
