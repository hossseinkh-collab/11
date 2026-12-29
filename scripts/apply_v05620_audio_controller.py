from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def replace_once(path, old, new):
    target = ROOT / path
    value = target.read_text(encoding="utf-8")
    if new in value:
        return
    if old not in value:
        raise SystemExit(f"Patch anchor missing in {path}: {old[:80]!r}")
    target.write_text(value.replace(old, new, 1), encoding="utf-8")

replace_once("src/dubbing/controller.py",
    "from .reconnect import ReconnectPolicy\n",
    "from .reconnect import ReconnectPolicy\nfrom .input.audio_source import AudioInputConfig, AudioInputMode\n")
replace_once("src/dubbing/controller.py",
'''    def start(self, url: str, *, timeout=10, audio_stream_index=None, headers=None, fallback_streams=None):
        if not url or not url.strip(): raise ValueError("A stream URL is required")
''',
'''    def start(self, url: str | AudioInputConfig, *, timeout=10, audio_stream_index=None, headers=None, fallback_streams=None):
        if isinstance(url, AudioInputConfig):
            if audio_stream_index is not None or headers or fallback_streams:
                raise ValueError("Typed audio input carries its own source options; do not pass IPTV-only arguments")
            if url.mode is AudioInputMode.IPTV:
                source_label = "IPTV"
            elif url.mode is AudioInputMode.SYSTEM_AUDIO:
                source_label = "Windows system audio loopback"
            else:
                source_label = "Microphone"
        else:
            if not isinstance(url, str) or not url.strip(): raise ValueError("A stream URL or AudioInputConfig is required")
            source_label = "IPTV"
''')
replace_once("src/dubbing/controller.py",
'''            candidates = self._normalize_fallback_streams(url, headers, audio_stream_index, fallback_streams)
            import inspect
''',
'''            if isinstance(url, AudioInputConfig):
                candidates = [{"source": url, "headers": {}, "audio_stream_index": None}]
            else:
                candidates = self._normalize_fallback_streams(url, headers, audio_stream_index, fallback_streams)
            import inspect
''')
replace_once("src/dubbing/controller.py",
    'self._ingest.start(candidate["url"], audio_stream_index=candidate["audio_stream_index"], headers=candidate["headers"])',
    'self._ingest.start(candidate.get("source", candidate.get("url")), audio_stream_index=candidate["audio_stream_index"], headers=candidate["headers"])')
replace_once("src/dubbing/controller.py",
'''self._ingest.start(candidate["url"],
                        audio_stream_index=candidate["audio_stream_index"],''',
'''self._ingest.start(candidate.get("source", candidate.get("url")),
                        audio_stream_index=candidate["audio_stream_index"],''')
replace_once("src/dubbing/controller.py", 'self._status("Live dubbing started")',
             'self._status(f"Live dubbing started · input: {source_label}")')

tests = ROOT / "tests/test_controller.py"
text = tests.read_text(encoding="utf-8")
if "class TypedAudioInputControllerTests" not in text:
    text += '''

class TypedAudioInputControllerTests(unittest.TestCase):
    def test_controller_accepts_system_loopback_config_and_runs_shared_pipeline(self):
        from src.dubbing.input.audio_source import AudioInputConfig, AudioInputMode
        statuses = []
        sink = Sink()
        capture = FakeCapture()
        controller = DubbingController(translator=Translator(), synthesizer=Synth(), sink=sink,
            asr=FakeASR(), capture=capture, on_status=statuses.append,
            pipeline_latency_budget_seconds=60.0)
        controller.start(AudioInputConfig(AudioInputMode.SYSTEM_AUDIO))
        deadline = time.time() + 3
        while not sink.played.is_set() and time.time() < deadline:
            time.sleep(.02)
        self.assertTrue(sink.played.is_set(), statuses)
        self.assertIsInstance(capture.url, AudioInputConfig)
        self.assertEqual(capture.url.mode, AudioInputMode.SYSTEM_AUDIO)
        self.assertTrue(any('input: windows system audio loopback' in s.lower() for s in statuses), statuses)
        self.assertTrue(controller.stop())

    def test_controller_rejects_mixed_typed_source_and_iptv_options(self):
        from src.dubbing.input.audio_source import AudioInputConfig, AudioInputMode
        controller = DubbingController(translator=Translator(), synthesizer=Synth(), sink=Sink(),
            asr=FakeASR(), capture=FakeCapture())
        with self.assertRaisesRegex(ValueError, 'Typed audio input'):
            controller.start(AudioInputConfig(AudioInputMode.SYSTEM_AUDIO), headers={'X-Test':'bad'})
'''
    tests.write_text(text, encoding="utf-8")

replace_once("VERSION", "0.56.19", "0.56.20")
replace_once("scripts/restore_source_bundle.ps1", 'BundleVersion = "0.56.19"', 'BundleVersion = "0.56.20"')
replace_once("packaging/LiveDubbing.iss", 'AppVersion "0.56.19"', 'AppVersion "0.56.20"')
readme = ROOT / "README.md"
value = readme.read_text(encoding="utf-8")
value = value.replace("**Version: 0.56.19**", "**Version: 0.56.20**", 1)
value = value.replace("### Validation snapshot (v0.56.18)", "### Validation snapshot (v0.56.20)", 1)
if "### v0.56.20 audio-input controller integration" not in value:
    value += "\n\n### v0.56.20 audio-input controller integration\n- The shared dubbing controller accepts validated typed audio sources, including Windows system-audio loopback and explicit microphone inputs, without IPTV URL probing.\n- Deterministic Windows QA covers controller-to-PCM ingest; physical WASAPI/microphone hardware capture remains a separate manual verification.\n"
readme.write_text(value, encoding="utf-8")
changelog = ROOT / "CHANGELOG.md"
value = changelog.read_text(encoding="utf-8")
if "### v0.56.20" not in value:
    changelog.write_text("### v0.56.20\n- Allow the shared dubbing controller to ingest typed IPTV, Windows system-loopback, and microphone configurations.\n- Add controller integration coverage for system-loopback input and reject mixed IPTV-only options.\n\n" + value, encoding="utf-8")
print("v0.56.20 typed audio-input controller patch applied")
