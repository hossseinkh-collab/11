from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]

def replace(path, old, new):
    p = ROOT / path
    s = p.read_text(encoding='utf-8')
    if new in s: return
    if old not in s: raise SystemExit(f'missing patch anchor: {path}: {old[:100]!r}')
    p.write_text(s.replace(old, new, 1), encoding='utf-8')

replace('src/dubbing/input/capture.py', 'class CaptureUnavailable(RuntimeError): pass\n', '''class CaptureUnavailable(RuntimeError): pass

def parse_directshow_audio_devices(stderr: str) -> list[str]:
    """Extract unique audio input names from FFmpeg's DirectShow listing."""
    import re
    devices, in_audio_section = [], False
    for raw in str(stderr).splitlines():
        line = raw.strip()
        if re.search(r"DirectShow audio devices", line, re.IGNORECASE):
            in_audio_section = True
            continue
        if re.search(r"DirectShow video devices", line, re.IGNORECASE):
            in_audio_section = False
            continue
        if not in_audio_section: continue
        match = re.search(r'"([^"\\r\\n]+)"\\s*\\(audio\\)', line, re.IGNORECASE)
        if match:
            name = match.group(1).strip()
            if name and name not in devices: devices.append(name)
    return devices

def list_directshow_audio_devices(ffmpeg: str, timeout: float = 8.0) -> list[str]:
    """Enumerate DirectShow audio inputs; FFmpeg's nonzero exit is expected."""
    import subprocess
    if not ffmpeg: raise CaptureUnavailable('ffmpeg executable not found')
    try:
        result = subprocess.run(
            [ffmpeg, '-hide_banner', '-list_devices', 'true', '-f', 'dshow', '-i', 'dummy'],
            stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
            timeout=max(1.0, float(timeout)), check=False, shell=False)
    except subprocess.TimeoutExpired as exc:
        raise CaptureUnavailable(f'DirectShow device enumeration timed out after {timeout}s') from exc
    except OSError as exc:
        raise CaptureUnavailable(f'Could not enumerate DirectShow devices: {exc}') from exc
    stderr = result.stderr.decode('utf-8', 'replace') if isinstance(result.stderr, bytes) else str(result.stderr or '')
    return parse_directshow_audio_devices(stderr)
''')

replace('src/ui/main_window.py', '''        self.microphone_device = QLineEdit()
        self.microphone_device.setEnabled(False)
        self.microphone_device.setPlaceholderText("Exact DirectShow microphone name")
        self.microphone_device.setToolTip("Enter the exact DirectShow audio device name reported by FFmpeg.")
        sourcebox.addWidget(self.microphone_device, 2)
''', '''        self.microphone_device = QComboBox()
        self.microphone_device.setEditable(True)
        self.microphone_device.setEnabled(False)
        self.microphone_device.setInsertPolicy(QComboBox.InsertPolicy.NoInsert)
        self.microphone_device.setPlaceholderText("Select or enter DirectShow microphone name")
        self.microphone_device.setToolTip("Refresh to list microphones; manual entry remains available if enumeration fails.")
        sourcebox.addWidget(self.microphone_device, 2)
        self.refresh_microphones_button = QPushButton("↻ Microphones")
        self.refresh_microphones_button.setEnabled(False)
        self.refresh_microphones_button.clicked.connect(self.refresh_microphone_devices)
        sourcebox.addWidget(self.refresh_microphones_button)
''')
replace('src/ui/main_window.py', '''        self.microphone_device.setEnabled(mode == "microphone")
        self.streams.setEnabled(mode == "iptv")
''', '''        self.microphone_device.setEnabled(mode == "microphone")
        self.refresh_microphones_button.setEnabled(mode == "microphone")
        self.streams.setEnabled(mode == "iptv")
''')
replace('src/ui/main_window.py', '''    def _set_status(self, text):
''', '''    def refresh_microphone_devices(self):
        from src.dubbing.input.capture import list_directshow_audio_devices
        current = self.microphone_device.currentText().strip()
        self.refresh_microphones_button.setEnabled(False)
        self.status.setText("Enumerating Windows microphone devices…")
        try:
            devices = list_directshow_audio_devices(self.ffmpeg_probe.ffmpeg, timeout=8.0)
            self.microphone_device.clear()
            self.microphone_device.addItems(devices)
            if current:
                index = self.microphone_device.findText(current)
                if index >= 0: self.microphone_device.setCurrentIndex(index)
                else: self.microphone_device.setEditText(current)
            if devices: self.status.setText(f"Found {len(devices)} DirectShow audio device(s).")
            else: self.status.setText("No DirectShow microphones found; enter the exact device name manually.")
        except Exception as exc:
            self.status.setText(f"Microphone enumeration unavailable: {exc}")
        finally:
            self.refresh_microphones_button.setEnabled(self.audio_input_selector.currentData() == "microphone")

    def _set_status(self, text):
''')
replace('src/ui/main_window.py', 'device=self.microphone_device.text().strip()', 'device=self.microphone_device.currentText().strip()')
replace('tests/test_pyside6_smoke.py', '''            self.assertFalse(window.microphone_device.isEnabled())
            window.audio_input_selector.setCurrentIndex(1)
''', '''            self.assertFalse(window.microphone_device.isEnabled())
            self.assertFalse(window.refresh_microphones_button.isEnabled())
            self.assertTrue(window.microphone_device.isEditable())
            window.audio_input_selector.setCurrentIndex(1)
''')
replace('tests/test_pyside6_smoke.py', '''            window.audio_input_selector.setCurrentIndex(2)
            self.assertTrue(window.microphone_device.isEnabled())
''', '''            window.audio_input_selector.setCurrentIndex(2)
            self.assertTrue(window.microphone_device.isEnabled())
            self.assertTrue(window.refresh_microphones_button.isEnabled())
''')
(ROOT / 'tests/test_directshow_enumeration.py').write_text('''import unittest
from src.dubbing.input.capture import parse_directshow_audio_devices

class DirectShowEnumerationTests(unittest.TestCase):
    def test_extracts_unique_audio_devices_and_ignores_video_section(self):
        stderr = ('[dshow] DirectShow video devices\\n'
                  '[dshow]  "Integrated Camera" (video)\\n'
                  '[dshow] DirectShow audio devices\\n'
                  '[dshow]  "Microphone (USB Audio)" (audio)\\n'
                  '[dshow]  "Stereo Mix (Realtek Audio)" (audio)\\n'
                  '[dshow]  "Microphone (USB Audio)" (audio)\\n')
        self.assertEqual(parse_directshow_audio_devices(stderr),
                         ['Microphone (USB Audio)', 'Stereo Mix (Realtek Audio)'])
    def test_empty_or_unrecognized_output_returns_empty_list(self):
        self.assertEqual(parse_directshow_audio_devices(''), [])
        self.assertEqual(parse_directshow_audio_devices('DirectShow audio devices\\nnone'), [])

if __name__ == '__main__': unittest.main()
''', encoding='utf-8')
(ROOT / 'VERSION').write_text('0.56.22\n', encoding='utf-8')
p = ROOT / 'README.md'; s = p.read_text(encoding='utf-8')
import re
# Keep the release version at the first byte: the metadata test checks startswith().
if s.startswith('**Version: 0.56.21**'):
    s = s.replace('**Version: 0.56.21**', '**Version: 0.56.22**', 1)
elif not s.startswith('**Version: 0.56.22**'):
    s = '**Version: 0.56.22** — Windows microphone enumeration is available.\n\n' + s
s = re.sub(r'### Validation snapshot \(v[0-9.]+\)', '### Validation snapshot (v0.56.22)', s, count=1)
if '### Microphone selection (v0.56.22)' not in s:
    s += '\n\n### Microphone selection (v0.56.22)\n\nThe microphone selector can enumerate Windows DirectShow audio devices through FFmpeg. The list is refreshed on demand; manual entry remains available when enumeration is unavailable. Actual device availability depends on the Windows host and its audio drivers.\n'
p.write_text(s, encoding='utf-8')
p = ROOT / 'CHANGELOG.md'; s = p.read_text(encoding='utf-8')
lines = s.splitlines()
if lines and (lines[0].startswith('## [0.56.22]') or lines[0].startswith('### v0.56.22')):
    lines = lines[1:]
entry = ['### v0.56.22', '- Added on-demand DirectShow microphone enumeration with an editable fallback selector.', '- Added parser regression coverage for mixed audio/video listings and duplicate names.', '']
p.write_text('\\n'.join(entry + lines) + '\\n', encoding='utf-8')
for path in ['packaging/LiveDubbing.iss', 'scripts/restore_source_bundle.ps1']:
    p = ROOT / path; p.write_text(p.read_text(encoding='utf-8').replace('0.56.21', '0.56.22'), encoding='utf-8')
