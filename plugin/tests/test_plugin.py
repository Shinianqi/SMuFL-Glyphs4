"""Check the Glyphs 4 menu wrapper without launching the application."""

import os
from pathlib import Path
import runpy
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest import mock


class TestPlugin(unittest.TestCase):
    def test_reload_retargets_existing_menu_item_and_restores_script_environment(self):
        path = Path(__file__).resolve().parents[1] / "bundle/Contents/Resources/plugin.py"
        items = []
        menu = SimpleNamespace(submenu=lambda: SimpleNamespace(itemArray=lambda: items), append=items.append)
        item = mock.Mock()
        menu_item = mock.Mock()
        menu_item.alloc.return_value.initWithTitle_action_keyEquivalent_.return_value = item
        exporter = mock.Mock()
        modules = {
            "objc": SimpleNamespace(python_method=lambda method: method),
            "AppKit": SimpleNamespace(NSMenuItem=menu_item),
            "GlyphsApp": SimpleNamespace(Glyphs=SimpleNamespace(menu={"script": menu}), SCRIPT_MENU="script"),
            "GlyphsApp.plugins": SimpleNamespace(GeneralPlugin=object),
            "smufl_metadata_exporter": exporter,
        }
        with tempfile.TemporaryDirectory() as home, mock.patch.dict(os.environ, HOME=home), \
                mock.patch.dict(sys.modules, modules), mock.patch.object(sys, "path", list(sys.path)):
            for previous in (None, "0"):
                if previous is None:
                    os.environ.pop("SMUFL_EXPORTER_NO_MAIN", None)
                else:
                    os.environ["SMUFL_EXPORTER_NO_MAIN"] = previous
                plugin = runpy.run_path(str(path))["SMuFLMetadataPlugin"]()
                self.assertEqual(os.environ.get("SMUFL_EXPORTER_NO_MAIN"), previous)
                plugin.settings()
                item.title.return_value = plugin.name
                plugin.start()
                self.assertEqual(items, [item])
                item.setTarget_.assert_called_with(plugin)
            item.setAction_.assert_called_once_with(plugin.exportMetadata_)
            exporter.main.assert_not_called()
            plugin.exportMetadata_(item)
            exporter.main.assert_called_once_with()
