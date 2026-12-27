import importlib.util
import io
import json
import unittest
from pathlib import Path
from unittest.mock import patch

SCRIPT = Path(__file__).parents[1] / "scripts" / "native_proxy.py"
SPEC = importlib.util.spec_from_file_location("native_proxy", SCRIPT)
native = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(native)


class NativeProxyTest(unittest.TestCase):
    def setUp(self):
        name = "lightnow_proxy-2.0.0" + native.SUFFIX
        self.wheel = dict(filename=name, url="https://example.test/" + name,
                          digests={"sha256": "fixture"}, packagetype="bdist_wheel", yanked=False)

    def test_selects_only_macos_arm64(self):
        other = self.wheel["filename"].replace("macosx_14_0_arm64", "win_amd64")
        release = {"urls": [dict(self.wheel, filename=other), self.wheel]}
        self.assertEqual(native.select_wheel(release, "2.0.0"), (self.wheel["url"], "fixture"))

    def test_rejects_missing_ambiguous_or_yanked_artifacts(self):
        for items in ([], [self.wheel, self.wheel], [dict(self.wheel, yanked=True)],
                      [dict(self.wheel, packagetype="sdist")], [dict(self.wheel, url="wrong")]):
            with self.assertRaises(ValueError):
                native.select_wheel({"urls": items}, "2.0.0")

    def test_rejects_non_pypi_sources(self):
        with self.assertRaises(ValueError):
            native.check_artifact(self.wheel["url"], "fixture")

    def test_refuses_unresolved_install(self):
        with self.assertRaises(ValueError):
            native.render("2.0.0", self.wheel["url"], "fixture", {"install": []})

    def test_published_wheel_and_dependency_hashes_reach_formula(self):
        url = "https://files.pythonhosted.org/packages/" + self.wheel["filename"]
        digest = "1" * 64
        wheel = dict(self.wheel, url=url, digests={"sha256": digest})
        dependency = "https://files.pythonhosted.org/packages/dep-1-py3-none-any.whl"
        report = {"install": [
            {"metadata": {"name": name, "version": version},
             "download_info": {"url": source, "archive_info": {"hashes": {"sha256": sha}}}}
            for name, version, source, sha in [
                ("lightnow-proxy", "2.0.0", url, digest), ("dep", "1", dependency, "2" * 64)
            ]
        ]}
        with (patch.object(native.urllib.request, "urlopen", return_value=io.StringIO(json.dumps({"urls": [wheel]}))),
              patch.object(native.sys, "platform", "darwin"), patch.object(native.sys, "version_info", (3, 13)),
              patch.object(native.platform, "machine", return_value="arm64"),
              patch.object(native.subprocess, "check_output", return_value=json.dumps(report)) as resolve,
              patch.object(native, "CLI") as cli, patch.object(native, "FORMULA") as output):
            cli.read_text.return_value = '  resource "dep" do\n'
            native.main("2.0.0", "1.12.3", "", "")
            self.assertIn(f"{url}#sha256={digest}", resolve.call_args.args[0])
            formula, = output.write_text.call_args.args
            self.assertIn('conflicts_with "lightnow-cli"', formula)
            updated, = cli.write_text.call_args.args
            self.assertIn('conflicts_with "lightnow-proxy"', updated)
            for source, sha in [(url, digest), (dependency, "2" * 64)]:
                self.assertIn(f'url "{source}", using: :nounzip', formula)
                self.assertIn(f'sha256 "{sha}"', formula)
            self.assertNotIn("@RESOURCES@", formula)
