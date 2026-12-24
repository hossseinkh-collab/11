"""Offline end-to-end coverage for the real FFmpeg capture/dubbing path."""
from __future__ import annotations

import math
import shutil
import struct
import tempfile
import threading
import time
import unittest
import wave
from pathlib import Path

from src.dubbing.controller import DubbingController
from src.dubbing.input import FFmpegAudioCapture


class _DeterministicASR:
    def transcribe(self, pcm: bytes, sample_rate: int):
        if sample_rate != 16000 or not pcm:
            raise AssertionError("ASR must receive non-empty 16 kHz PCM")
        return "offline integration speech", "en"


class _DeterministicTranslator:
    async def translate(self, text: str, source_language: str, target_language: str,
                        context: str = "") -> str:
        assert text == "offline integration speech"
        assert source_language == "en"
        assert target_language == "fa"
        return "گفتار آزمایشی آفلاین"


class _DeterministicSynthesizer:
    async def synthesize(self, text: str, speaker_id=None):
        assert text == "گفتار آزمایشی آفلاین"
        return b"synthetic-dub-audio", 0.45


class _RecordingSink:
    def __init__(self):
        self.played = threading.Event()
        self.calls = []

    async def play(self, audio, source_pts, duration, playback_rate=1.0):
        self.calls.append((audio, source_pts, duration, playback_rate))
        self.played.set()


class FFmpegDubbingEndToEndTests(unittest.TestCase):
    def test_local_wave_runs_through_ffmpeg_vad_asr_translation_tts_and_sink(self):
        if not shutil.which("ffmpeg"):
            self.skipTest("FFmpeg is not installed")

        with tempfile.TemporaryDirectory() as temp_dir:
            wave_path = Path(temp_dir) / "offline-dialogue.wav"
            sample_rate = 16000
            voiced_frames = int(sample_rate * 0.9)
            silence_frames = int(sample_rate * 0.55)
            samples = [
                int(12000 * math.sin(2 * math.pi * 440 * index / sample_rate))
                for index in range(voiced_frames)
            ] + [0] * silence_frames
            pcm = struct.pack("<" + "h" * len(samples), *samples)
            with wave.open(str(wave_path), "wb") as audio_file:
                audio_file.setnchannels(1)
                audio_file.setsampwidth(2)
                audio_file.setframerate(sample_rate)
                audio_file.writeframes(pcm)

            sink = _RecordingSink()
            statuses = []
            controller = DubbingController(
                translator=_DeterministicTranslator(),
                synthesizer=_DeterministicSynthesizer(),
                sink=sink,
                asr=_DeterministicASR(),
                capture=FFmpegAudioCapture(),
                on_status=statuses.append,
                vad_threshold=300,
                reconnect_attempts=0,
                pipeline_latency_budget_seconds=60.0,
            )
            try:
                controller.start(str(wave_path), timeout=10)
                deadline = time.monotonic() + 8
                while not sink.played.is_set() and time.monotonic() < deadline:
                    time.sleep(0.02)
                self.assertTrue(sink.played.is_set(), statuses)
                self.assertEqual(sink.calls[0][0], b"synthetic-dub-audio")
                self.assertGreaterEqual(sink.calls[0][2], 0.0)
                self.assertTrue(controller.stop(timeout=5))
                stats = controller.stats
                self.assertIsNotNone(stats)
                self.assertGreaterEqual(stats.received, 1)
                self.assertGreaterEqual(stats.translated, 1)
                self.assertGreaterEqual(stats.synthesized, 1)
                self.assertGreaterEqual(stats.played, 1)
            finally:
                controller.stop(timeout=5)


if __name__ == "__main__":
    unittest.main()
