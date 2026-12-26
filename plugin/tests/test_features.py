"""Regression cases for mapping OpenType substitution rules to SMuFL."""

import os
from types import SimpleNamespace
import unittest

if __package__:
    from .test_exporter import Feature, Font, Glyph, ROOT, exporter
else:
    from test_exporter import Feature, Font, Glyph, ROOT, exporter


class TestFeatureRules(unittest.TestCase):
    def export(self, tag, code, classes=(), extra=()):
        glyphs = [
            Glyph("gClef", "E050"), Glyph("fClef", "E062"), Glyph("timeSig8", "E088"),
            Glyph("gClefCustom", "F780", note="Custom clef"), Glyph("fClefCustom", "F781"),
        ]
        font = Font(glyphs + list(extra), features=[Feature(tag, code)], classes=classes)
        result = exporter.run_export(font, None, script_dir=ROOT, write=False)
        self.assertTrue(result.report.ok, exporter.format_report(result))
        return result.metadata, {issue.code for issue in result.report.warnings}

    def test_glyphs_classes_resolve_members_in_order(self):
        classes = [
            SimpleNamespace(name="clefs", code="gClef # comment\n fClef"),
            SimpleNamespace(name="variants", code="gClefCustom fClefCustom"),
        ]
        data, warnings = self.export("ss01", "sub @clefs by @variants;", classes)
        self.assertNotIn("feature-unsupported", warnings)
        members = data["sets"]["ss01"]["glyphs"]
        self.assertEqual([(g["alternateFor"], g["name"]) for g in members],
                         [("gClef", "gClefCustom"), ("fClef", "fClefCustom")])
        self.assertEqual(members[0]["description"], "Custom clef")

    def test_inline_classes_and_named_alternates(self):
        classes = [SimpleNamespace(code="@variants = [gClefCustom fClefCustom];")]
        data, _ = self.export("cv01", "sub [gClef fClef] by @variants;", classes)
        alts = data["glyphsWithAlternates"]
        self.assertEqual(alts["fClef"]["alternates"], [{"name": "fClefCustom", "codepoint": "U+F781"}])
        data, _ = self.export("salt", "sub gClef from @variants;", classes)
        self.assertEqual(len(data["glyphsWithAlternates"]["gClef"]["alternates"]), 2)
        code = "lookup A { sub fClef by fClefCustom; sub gClef by gClefCustom; } A;"
        data, warnings = self.export("ss01", code)
        self.assertEqual(set(data["glyphsWithAlternates"]), {"gClef", "fClef"})
        self.assertNotIn("feature-unsupported", warnings)

    def test_skip_unresolved_or_ambiguous_substitutions_without_partial_output(self):
        for code in ("sub @unknown by @variants;",
                     "sub [gClef fClef] by [gClefCustom];",
                     "sub [gClef fClef] by [gClefCustom missingGlyph];",
                     "sub gClef fClef by gClefCustom;",
                     "sub gClef' timeSig8 by gClefCustom;",
                     "sub gClef from [gClefCustom @unknown];",
                     "lookup A { sub gClef' fClef by gClefCustom; } A;",
                     "lookup A;"):
            with self.subTest(code=code):
                data, warnings = self.export("ss01", code)
                self.assertNotIn("glyphsWithAlternates", data)
                self.assertNotIn("sets", data)
                self.assertIn("feature-unsupported", warnings)

    def test_shared_alternate_does_not_inherit_an_arbitrary_base(self):
        data, warnings = self.export("ss01", "sub [gClef fClef] by gClefCustom;")
        self.assertEqual(set(data["glyphsWithAlternates"]), {"gClef", "fClef"})
        self.assertEqual(data["optionalGlyphs"]["gClefCustom"]["classes"], [])
        self.assertNotIn("sets", data)
        self.assertIn("alternate-conflict", warnings)
        self.assertIn("set-conflict", warnings)

    def test_shared_target_can_have_distinct_bases_in_separate_sets(self):
        font = Font([Glyph("gClef", "E050"), Glyph("fClef", "E062"), Glyph("myClef", "F780")],
                    features=[Feature("ss01", "sub gClef by myClef;"), Feature("ss02", "sub fClef by myClef;")])
        result = exporter.run_export(font, None, write=False)
        self.assertTrue(result.report.ok, exporter.format_report(result))
        sets = result.metadata["sets"]
        self.assertEqual(sets["ss01"]["glyphs"][0]["alternateFor"], "gClef")
        self.assertEqual(sets["ss02"]["glyphs"][0]["alternateFor"], "fClef")

    def test_single_member_class_keeps_its_component_position(self):
        classes = [SimpleNamespace(name="octaves", code="timeSig8")]
        data, _ = self.export("liga", "sub gClef @octaves by gClefCustom;", classes)
        self.assertEqual(data["ligatures"]["gClefCustom"]["componentGlyphs"], ["gClef", "timeSig8"])

    def test_optional_glyph_suffixes_and_custom_set_types_survive(self):
        extra = [Glyph("gClef.ss09", "F782", note="Narrow"), Glyph("fClef.salt", "F783")]
        data, warnings = self.export("liga", "", extra=extra)
        self.assertEqual(data["sets"]["ss09"]["type"], "timeSigsLargeNarrow")
        self.assertIn("set-type-extension", warnings)
        self.assertEqual(data["sets"]["ss09"]["glyphs"][0]["description"], "Narrow")
        self.assertEqual(data["optionalGlyphs"]["gClef.ss09"]["codepoint"], "U+F782")
        self.assertEqual(data["glyphsWithAlternates"]["fClef"]["alternates"][0]["name"], "fClef.salt")

    def test_suffix_does_not_override_an_explicit_rule(self):
        data, warnings = self.export("salt", "sub gClef' fClef by gClef.salt01;",
                                     extra=[Glyph("gClef.salt01", "F782")])
        self.assertIn("feature-unsupported", warnings)
        self.assertNotIn("glyphsWithAlternates", data)
        self.assertIn("gClef.salt01", data["optionalGlyphs"])

    def test_unresolved_class_cannot_silently_shorten_a_ligature(self):
        code = "sub gClef @unknown timeSig8 by gClefCustom; sub fClef timeSig8 by fClefCustom;"
        data, warnings = self.export("liga", code)
        self.assertEqual(list(data["ligatures"]), ["fClefCustom"])
        self.assertIn("feature-unsupported", warnings)

    def test_ambiguous_ligatures_are_omitted_even_with_underscore_names(self):
        for code in ("sub [gClef fClef] timeSig8 by gClef_timeSig8;",
                     "sub gClef timeSig8 by gClef_timeSig8; sub fClef timeSig8 by gClef_timeSig8;"):
            with self.subTest(code=code):
                data, warnings = self.export("liga", code, extra=[Glyph("gClef_timeSig8", "F782")])
                self.assertNotIn("ligatures", data)
                self.assertIn("ligature-conflict", warnings)

    def test_duplicating_the_same_sequence_is_unambiguous(self):
        data, warnings = self.export("dlig", "sub gClef timeSig8 by gClefCustom;" * 2)
        self.assertIn("gClefCustom", data["ligatures"])
        self.assertNotIn("ligature-conflict", warnings)

    def test_infer_ligature_name_only_when_no_ligature_rules_exist(self):
        data, _ = self.export("salt", "", extra=[Glyph("gClef_timeSig8", "F782")])
        self.assertEqual(data["ligatures"]["gClef_timeSig8"]["componentGlyphs"], ["gClef", "timeSig8"])

    def test_feature_target_requires_an_actual_pua_assignment(self):
        official = os.path.join(os.path.dirname(ROOT), "data", "upstream", "glyphnames.json")
        for codes in (["266F"], ["266F", "E262"]):
            with self.subTest(codes=codes):
                font = Font([Glyph("gClef", "E050"), Glyph("uni266F", unicodes=codes)],
                            features=[Feature("ss01", "sub gClef by uni266F;")])
                result = exporter.run_export(font, None, glyphnames_path=official, write=False)
                self.assertTrue(result.report.ok, exporter.format_report(result))
                if "E262" in codes:
                    self.assertEqual(result.metadata["glyphsWithAlternates"]["gClef"]["alternates"],
                                     [{"name": "accidentalSharp", "codepoint": "U+E262"}])
                else:
                    self.assertNotIn("glyphsWithAlternates", result.metadata)
                    self.assertNotIn("sets", result.metadata)
                    self.assertIn("alternate-no-codepoint", {i.code for i in result.report.warnings})

    def test_unsupported_class_preserves_explicit_source_fallback(self):
        source = {"ligatures": {"gClef8vb": {"codepoint": "U+E052", "componentGlyphs": ["gClef", "timeSig8"]}}}
        names = exporter.load_glyphnames(ROOT)
        for rule in ("sub gClef @missing by gClef8vb;", "sub [gClef fClef] timeSig8 by gClef8vb;"):
            with self.subTest(rule=rule):
                font = Font([Glyph("gClef", "E050"), Glyph("fClef", "E062"), Glyph("timeSig8", "E088"),
                             Glyph("gClef8vb", "E052")], features=[Feature("liga", rule)])
                report = exporter.Report()
                metadata, _, optional = exporter.build_metadata(font, {}, names, report, source=source)
                self.assertTrue(exporter.validate_metadata(metadata, names, optional, report))
                self.assertTrue(report.ok, report.errors)
                self.assertEqual(metadata["ligatures"], source["ligatures"])
                self.assertIn("source-fallback", {i.code for i in report.warnings})

    def test_unencoded_target_has_no_invented_feature_codepoint(self):
        data, warnings = self.export("liga", "sub gClef timeSig8 by gClef8vb;", extra=[Glyph("gClef8vb")])
        self.assertNotIn("ligatures", data)
        self.assertIn("ligature-no-codepoint", warnings)

    def test_source_fallback_filters_removed_and_reencoded_targets(self):
        font = Font([Glyph("gClef", "E050"), Glyph("timeSig8", "E088"),
                     Glyph("gClefCustom", "F782"), Glyph("other", "F700"),
                     Glyph("kept", "F783")], features=[Feature("liga", "lookup A;")])
        alts = [{"codepoint": "U+F700", "name": "gClefCustom"},
                {"codepoint": "U+F783", "name": "kept"}]
        source = {
            "ligatures": {
                name: {"codepoint": cp, "componentGlyphs": ["gClef", "timeSig8"],
                       "description": "Source description"}
                for name, cp in (("gClefCustom", "U+F700"), ("gClef8vb", "U+E052"),
                                 ("kept", "U+F783"))
            },
            "glyphsWithAlternates": {"gClef": {"alternates": alts}},
            "sets": {"ss01": {"type": "custom", "description": "Sample",
                              "glyphs": [dict(a, alternateFor="gClef") for a in alts]}},
        }
        report = exporter.Report()
        names = exporter.load_glyphnames(ROOT)
        data, _, optional = exporter.build_metadata(font, {}, names, report, source=source)
        self.assertTrue(exporter.validate_metadata(data, names, optional, report), report.errors)
        self.assertTrue(report.ok, report.errors)
        self.assertEqual(data["ligatures"], {"kept": source["ligatures"]["kept"]})
        self.assertEqual(data["glyphsWithAlternates"]["gClef"]["alternates"], [alts[1]])
        self.assertEqual(data["sets"]["ss01"]["glyphs"], [dict(alts[1], alternateFor="gClef")])
        self.assertEqual(sum(i.code == "source-stale-target" for i in report.warnings), 4)
        self.assertEqual(len(source["sets"]["ss01"]["glyphs"]), 2)
        self.assertEqual(len(source["ligatures"]), 3)

    def test_validation_rejects_one_component_even_if_the_name_is_valid(self):
        data = {
            "fontName": "Test", "fontVersion": 1.0,
            "ligatures": {"gClef8vb": {"codepoint": "U+E052", "componentGlyphs": ["gClef"]}},
        }
        report = exporter.Report()
        names = exporter.load_glyphnames(ROOT)
        self.assertFalse(exporter.validate_metadata(data, names, set(), report))
        self.assertEqual([issue.code for issue in report.errors], ["schema-ligature-components"])
