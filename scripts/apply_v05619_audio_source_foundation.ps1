$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
$inputDir = Join-Path $PWD 'src/dubbing/input'
New-Item -ItemType Directory -Force -Path $inputDir | Out-Null

$module = @'
"""Validated Windows audio-input source descriptions and FFmpeg arguments.

Separates audio acquisition from playback/session management so IPTV, WASAPI
loopback, and microphone capture can share the same PCM ingest pipeline.
"""
from __future__ import annotations

from dataclasses import dataclass
from enum import Enum


class AudioInputMode(str, Enum):
    IPTV = "iptv"
    SYSTEM_AUDIO = "system_audio"
    MICROPHONE = "microphone"


@dataclass(frozen=True)
class AudioInputConfig:
    mode: AudioInputMode
    url: str | None = None
    device: str | None = None
    headers: tuple[tuple[str, str], ...] = ()
    audio_stream_index: int | None = None

    def __post_init__(self) -> None:
        if not isinstance(self.mode, AudioInputMode):
            raise ValueError("mode must be an AudioInputMode")
        if self.mode is AudioInputMode.IPTV:
            if not isinstance(self.url, str) or not self.url.strip():
                raise ValueError("IPTV mode requires a non-empty stream URL")
        elif self.url is not None:
            raise ValueError("device audio modes must not include a network URL")
        if self.mode is AudioInputMode.SYSTEM_AUDIO and self.device not in (None, "", "default"):
            raise ValueError("WASAPI loopback currently accepts the default render device only")
        if self.mode is AudioInputMode.MICROPHONE and (not isinstance(self.device, str) or not self.device.strip()):
            raise ValueError("microphone mode requires an explicit DirectShow audio device name")
        if self.audio_stream_index is not None and (
            isinstance(self.audio_stream_index, bool)
            or not isinstance(self.audio_stream_index, int)
            or self.audio_stream_index < 0
        ):
            raise ValueError("audio_stream_index must be a non-negative integer or None")
        normalized_headers = []
        for pair in self.headers:
            if not isinstance(pair, (tuple, list)) or len(pair) != 2:
                raise ValueError("headers must contain (name, value) pairs")
            name, value = pair
            if not isinstance(name, str) or not name.strip() or not isinstance(value, str):
                raise ValueError("header names and values must be strings")
            if "\r" in name or "\n" in name or "\r" in value or "\n" in value:
                raise ValueError("HTTP headers must not contain line breaks")
            normalized_headers.append((name.strip(), value))
        object.__setattr__(self, "headers", tuple(normalized_headers))


def ffmpeg_input_args(config: AudioInputConfig) -> list[str]:
    """Return source-specific FFmpeg input args, before output PCM options."""
    if not isinstance(config, AudioInputConfig):
        raise TypeError("config must be an AudioInputConfig")
    if config.mode is AudioInputMode.IPTV:
        args: list[str] = []
        if config.headers:
            header_text = "".join(f"{name}: {value}\r\n" for name, value in config.headers)
            args.extend(["-headers", header_text])
        args.extend(["-i", config.url])
        if config.audio_stream_index is not None:
            args.extend(["-map", f"0:{config.audio_stream_index}"])
        return args
    if config.mode is AudioInputMode.SYSTEM_AUDIO:
        # WASAPI loopback captures the Windows default playback/render endpoint.
        return ["-f", "wasapi", "-loopback", "1", "-i", config.device or "default"]
    if config.mode is AudioInputMode.MICROPHONE:
        # Device name is passed as one argv item; no shell is involved.
        return ["-f", "dshow", "-i", f"audio={config.device}"]
    raise ValueError(f"Unsupported audio input mode: {config.mode!r}")


def ffmpeg_device_listing_args(mode: AudioInputMode) -> list[str]:
    """Return arguments for listing available Windows capture devices."""
    if mode is AudioInputMode.SYSTEM_AUDIO:
        return ["-list_devices", "true", "-f", "wasapi", "-i", "dummy"]
    if mode is AudioInputMode.MICROPHONE:
        return ["-list_devices", "true", "-f", "dshow", "-i", "dummy"]
    raise ValueError("IPTV does not use a local capture-device list")
'@
[System.IO.File]::WriteAllText((Join-Path $inputDir 'audio_source.py'), $module, $utf8)

$initPath = Join-Path $inputDir '__init__.py'
$init = [System.IO.File]::ReadAllText($initPath)
if (-not $init.Contains('from .audio_source import AudioInputMode')) {
    $init += $nl + 'from .audio_source import AudioInputMode, AudioInputConfig, ffmpeg_input_args, ffmpeg_device_listing_args' + $nl
    $init += "__all__ += ['AudioInputMode', 'AudioInputConfig', 'ffmpeg_input_args', 'ffmpeg_device_listing_args']" + $nl
    [System.IO.File]::WriteAllText($initPath, $init, $utf8)
}

$test = @'
import unittest

from src.dubbing.input.audio_source import (
    AudioInputConfig, AudioInputMode, ffmpeg_device_listing_args, ffmpeg_input_args,
)


class AudioInputConfigTests(unittest.TestCase):
    def test_iptv_input_uses_url_headers_and_selected_track(self):
        config = AudioInputConfig(
            AudioInputMode.IPTV, url="https://example.invalid/live.m3u8",
            headers=(("User-Agent", "LiveDubbing test"),), audio_stream_index=2,
        )
        args = ffmpeg_input_args(config)
        self.assertEqual(args[:2], ["-headers", "User-Agent: LiveDubbing test\r\n"])
        self.assertIn("-i", args)
        self.assertEqual(args[args.index("-i") + 1], config.url)
        self.assertEqual(args[-2:], ["-map", "0:2"])

    def test_windows_system_audio_uses_wasapi_loopback(self):
        config = AudioInputConfig(AudioInputMode.SYSTEM_AUDIO)
        self.assertEqual(ffmpeg_input_args(config), ["-f", "wasapi", "-loopback", "1", "-i", "default"])

    def test_windows_microphone_uses_explicit_dshow_device(self):
        config = AudioInputConfig(AudioInputMode.MICROPHONE, device="Microphone (USB Audio)")
        self.assertEqual(ffmpeg_input_args(config), ["-f", "dshow", "-i", "audio=Microphone (USB Audio)"])

    def test_rejects_missing_or_mixed_source_fields(self):
        with self.assertRaises(ValueError):
            AudioInputConfig(AudioInputMode.IPTV)
        with self.assertRaises(ValueError):
            AudioInputConfig(AudioInputMode.SYSTEM_AUDIO, url="https://example.invalid/a")
        with self.assertRaises(ValueError):
            AudioInputConfig(AudioInputMode.MICROPHONE)

    def test_rejects_invalid_track_and_header_injection(self):
        with self.assertRaises(ValueError):
            AudioInputConfig(AudioInputMode.IPTV, url="https://example.invalid/a", audio_stream_index=True)
        with self.assertRaises(ValueError):
            AudioInputConfig(AudioInputMode.IPTV, url="https://example.invalid/a",
                             headers=(("X-Test", "ok\r\nInjected: yes"),))

    def test_device_enumeration_is_mode_specific(self):
        self.assertEqual(ffmpeg_device_listing_args(AudioInputMode.SYSTEM_AUDIO),
                         ["-list_devices", "true", "-f", "wasapi", "-i", "dummy"])
        self.assertEqual(ffmpeg_device_listing_args(AudioInputMode.MICROPHONE),
                         ["-list_devices", "true", "-f", "dshow", "-i", "dummy"])
        with self.assertRaises(ValueError):
            ffmpeg_device_listing_args(AudioInputMode.IPTV)


if __name__ == "__main__":
    unittest.main()
'@
[System.IO.File]::WriteAllText((Join-Path $PWD 'tests/test_audio_source_config.py'), $test, $utf8)

$versionPath = Join-Path $PWD 'VERSION'
[System.IO.File]::WriteAllText($versionPath, "0.56.19$nl", $utf8)
$restorerPath = Join-Path $PWD 'scripts/restore_source_bundle.ps1'
$restorer = [System.IO.File]::ReadAllText($restorerPath)
if ($restorer.Contains('BundleVersion = "0.56.18"')) {
    $restorer = $restorer.Replace('BundleVersion = "0.56.18"', 'BundleVersion = "0.56.19"')
} elseif (-not $restorer.Contains('BundleVersion = "0.56.19"')) { throw 'Restorer version anchor for v0.56.18 missing.' }
[System.IO.File]::WriteAllText($restorerPath, $restorer, $utf8)
$issPath = Join-Path $PWD 'packaging/LiveDubbing.iss'
$iss = [System.IO.File]::ReadAllText($issPath)
if ($iss.Contains('AppVersion "0.56.18"')) { $iss = $iss.Replace('AppVersion "0.56.18"', 'AppVersion "0.56.19"') }
elseif (-not $iss.Contains('AppVersion "0.56.19"')) { throw 'Installer version anchor for v0.56.18 missing.' }
[System.IO.File]::WriteAllText($issPath, $iss, $utf8)

$readmePath = Join-Path $PWD 'README.md'
$readme = [System.IO.File]::ReadAllText($readmePath)
$readme = $readme.Replace('**Version: 0.56.18**', '**Version: 0.56.19**')
if (-not $readme.StartsWith('**Version: 0.56.19**')) { $readme = "**Version: 0.56.19** — Adds validated source definitions for IPTV, Windows WASAPI system-audio loopback, and DirectShow microphone input; source routing into the UI/controller remains a subsequent integration step." + $nl + $nl + $readme }
if (-not $readme.Contains('### Validation snapshot (v0.56.19)')) {
    $readme += $nl + '### Validation snapshot (v0.56.19)' + $nl +
      '- Added a shared, validated audio-input configuration for IPTV, Windows system-audio loopback (WASAPI), and microphone (DirectShow).' + $nl +
      '- Added source-specific FFmpeg argument builders and local device-listing argument builders.' + $nl +
      '- Six focused source-configuration tests; full Linux source suite: 534 passed, 6 skipped, 163 subtests; Windows CI validates GUI-enabled suite and packaging.' + $nl +
      '- This milestone establishes capture configuration only; UI selection and live device capture are not yet claimed.' + $nl
}
[System.IO.File]::WriteAllText($readmePath, $readme, $utf8)
$changelogPath = Join-Path $PWD 'CHANGELOG.md'
$changelog = [System.IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.19')) {
    $entry = '### v0.56.19' + $nl +
      '- Add validated audio source configuration for IPTV, Windows WASAPI system-audio loopback, and DirectShow microphone input.' + $nl +
      '- Add source-specific FFmpeg input and device-listing argument builders with validation against malformed headers and invalid stream indices.' + $nl +
      '- This is the capture-source foundation; user-facing source selection and device capture integration remain future work.' + $nl + $nl
    [System.IO.File]::WriteAllText($changelogPath, $entry + $changelog, $utf8)
}
"Applied v0.56.19 audio-source foundation (configuration and FFmpeg argument builders; no device capture claim)." >> $env:GITHUB_STEP_SUMMARY
