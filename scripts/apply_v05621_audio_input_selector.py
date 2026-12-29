from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def patch(path, old, new):
 p=ROOT/path; s=p.read_text(encoding="utf-8")
 if new in s: return
 if old not in s: raise SystemExit(f"missing patch anchor: {path}: {old[:90]!r}")
 p.write_text(s.replace(old,new,1),encoding="utf-8")
p=ROOT/"src/ui/main_window.py"
s=p.read_text(encoding="utf-8")
s=s.replace("        self.dubber = None\n        self.dubbing_status_signal.connect","        self.dubber = None\n        self._direct_audio_input_active = False\n        self.dubbing_status_signal.connect",1)
s=s.replace("        dubbox = QHBoxLayout()\n",'''        sourcebox = QHBoxLayout()
        sourcebox.addWidget(QLabel("Audio input"))
        self.audio_input_selector = QComboBox()
        self.audio_input_selector.addItem("IPTV stream", "iptv")
        self.audio_input_selector.addItem("Windows system audio (YouTube / browser)", "system_audio")
        self.audio_input_selector.addItem("Microphone", "microphone")
        self.audio_input_selector.setToolTip("Choose which audio source the Persian dubbing engine listens to.")
        self.audio_input_selector.currentIndexChanged.connect(self._audio_input_mode_changed)
        sourcebox.addWidget(self.audio_input_selector, 1)
        self.microphone_device = QLineEdit()
        self.microphone_device.setEnabled(False)
        self.microphone_device.setPlaceholderText("Exact DirectShow microphone name")
        self.microphone_device.setToolTip("Enter the exact DirectShow audio device name reported by FFmpeg.")
        sourcebox.addWidget(self.microphone_device, 2)
        layout.addLayout(sourcebox)
        dubbox = QHBoxLayout()
''',1)
anchor="    def _set_status(self, text):\n"
helper='''    def _audio_input_mode_changed(self, _index):
        mode = self.audio_input_selector.currentData()
        self.microphone_device.setEnabled(mode == "microphone")
        self.streams.setEnabled(mode == "iptv")
        self.channels.setEnabled(mode == "iptv")
        if mode == "system_audio":
            self.status.setText("System audio selected · WASAPI captures the default Windows playback device")
        elif mode == "microphone":
            self.status.setText("Microphone selected · enter the exact DirectShow device name")
        else:
            self.status.setText("IPTV selected · choose a channel and stream")

'''
if helper not in s: s=s.replace(anchor,helper+anchor,1)
s=s.replace('''        if current_state == "idle":
            self.dubber = None
        self.stop_button.setEnabled(controls["stop_enabled"])
        self.play_button.setEnabled(controls["preview_enabled"])
        self.start_dub_btn.setEnabled(controls["dubbing_enabled"])
        self.stop_dub_btn.setEnabled(controls["dubbing_stop_enabled"])
''','''        direct_running = bool(self._direct_audio_input_active and self.dubber and self.dubber.running)
        if current_state == "idle" and not direct_running:
            self.dubber = None
            self._direct_audio_input_active = False
        self.stop_button.setEnabled(controls["stop_enabled"] or direct_running)
        self.play_button.setEnabled(controls["preview_enabled"] and not direct_running)
        self.start_dub_btn.setEnabled(controls["dubbing_enabled"] and not direct_running)
        self.stop_dub_btn.setEnabled(controls["dubbing_stop_enabled"] or direct_running)
''',1)
a=s.index("    def start_dubbing(self):\n"); b=s.index("    def recover_pcm_output(self):\n",a)
method='''    def start_dubbing(self):
        mode = self.audio_input_selector.currentData()
        stream = self.selected_stream() if mode == "iptv" else None
        url = stream.get("url") if stream else None
        if mode == "iptv" and not url:
            QMessageBox.warning(self, "Select stream", "Choose an IPTV stream row first."); return
        key = self.gemini_key.text().strip(); model = self.piper_model.text().strip()
        if not key or not model:
            QMessageBox.warning(self, "Configuration", "Enter a Gemini API key and select a Piper .onnx voice model."); return
        try:
            from src.dubbing.input.audio_source import AudioInputConfig, AudioInputMode
            self.dubber = DubbingController.configured(api_key=key, piper_model=model,
                on_status=lambda message: self.dubbing_status_signal.emit(message), ffmpeg=self.ffmpeg_probe.ffmpeg)
            if mode == "iptv":
                channel_id = stream.get("channel_id")
                alternates = [c for c in self.db.streams_for_channel(channel_id) if c.get("stream_id") != stream.get("stream_id")]
                if self.pcm_output_checkbox.isChecked():
                    from src.dubbing.pcm_playback_coordinator import PCMPlaybackCoordinator
                    self._pcm_coordinator = PCMPlaybackCoordinator(sample_rate=48000, channels=2)
                    self._pcm_coordinator.set_mix_gains(dub_gain_db=self.dub_gain_slider.value(), duck_db=self.duck_gain_slider.value())
                    self.media_session.pcm_coordinator = self._pcm_coordinator
                else:
                    self._pcm_coordinator = None; self.media_session.pcm_coordinator = None
                idx = self.audio_track_selector.currentData()
                if self.media_session.state.value == "idle":
                    self.media_session.start_dubbing(url,self.dubber,timeout=60,audio_stream_index=idx,headers=stream.get("headers") or {},fallback_streams=alternates)
                else:
                    self.media_session.switch_to_dubbing(url,self.dubber,timeout=60,stop_timeout=8,audio_stream_index=idx,headers=stream.get("headers") or {},fallback_streams=alternates)
                self._direct_audio_input_active = False
                self.dubbing_status_signal.emit("IPTV dubbing running · Whisper ASR · Gemini translation · Piper voice")
            else:
                if self.media_session.state.value != "idle":
                    raise RuntimeError("Stop IPTV playback before starting a local audio input.")
                self._pcm_coordinator = None; self.media_session.pcm_coordinator = None
                if mode == "system_audio":
                    config=AudioInputConfig(AudioInputMode.SYSTEM_AUDIO); label="Windows system audio loopback"
                elif mode == "microphone":
                    device=self.microphone_device.text().strip()
                    if not device: raise ValueError("Enter the exact DirectShow microphone device name first.")
                    config=AudioInputConfig(AudioInputMode.MICROPHONE,device=device); label="Microphone: "+device
                else: raise ValueError("Unsupported audio input mode")
                self.dubber.start(config,timeout=60)
                self._direct_audio_input_active = True
                self.dubbing_status_signal.emit("Local audio dubbing running · "+label+" · Whisper ASR · Gemini translation · Piper voice")
            self._refresh_session_ui()
        except Exception as exc:
            self.dubber=None; self._direct_audio_input_active=False
            if self.media_session.state.value != "idle": self.media_session.stop(timeout=3)
            self.media_session.pcm_coordinator=None; self._pcm_coordinator=None
            QMessageBox.critical(self,"Dubbing startup failed",str(exc))

'''
s=s[:a]+method+s[b:]
old='''    def stop_dubbing(self):
        if self.dubber:
            ok = self.media_session.stop(timeout=10)
            if ok:
                self.dubber = None
                self.media_session.pcm_coordinator = None
                self._pcm_coordinator = None
            self.status.setText("Dubbing stopped" if ok else "Dubbing stop timed out · session still active")
            self._refresh_session_ui()
'''
new='''    def stop_dubbing(self):
        if self.dubber:
            if self._direct_audio_input_active:
                ok=self.dubber.stop(timeout=10)
                if ok: self._direct_audio_input_active=False; self.dubber=None
            else:
                ok=self.media_session.stop(timeout=10)
                if ok:
                    self.dubber=None; self.media_session.pcm_coordinator=None; self._pcm_coordinator=None
            self.status.setText("Dubbing stopped" if ok else "Dubbing stop timed out · session still active")
            self._refresh_session_ui()
'''
if old not in s: raise SystemExit("stop_dubbing anchor missing")
s=s.replace(old,new,1)
s=s.replace('''    def stop_playback(self):
        ok = self.media_session.stop(timeout=8)
''','''    def stop_playback(self):
        if self._direct_audio_input_active and self.dubber:
            ok=self.dubber.stop(timeout=8)
            if ok: self._direct_audio_input_active=False; self.dubber=None
            self.status.setText("Audio input stopped" if ok else "Stop timed out · capture still active")
            self._refresh_session_ui()
            return
        ok = self.media_session.stop(timeout=8)
''',1)
s=s.replace('''        stopped = self.media_session.stop(timeout=5)
        if not stopped:
''','''        direct_stopped=True
        if self._direct_audio_input_active and self.dubber:
            direct_stopped=self.dubber.stop(timeout=5)
            if direct_stopped: self._direct_audio_input_active=False; self.dubber=None
        stopped=direct_stopped and self.media_session.stop(timeout=5)
        if not stopped:
''',1)
if "self._audio_input_mode_changed(0)" not in s:
 s=s.replace("        self.setCentralWidget(root)\\n", "        self.setCentralWidget(root)\\n        self._audio_input_mode_changed(0)\\n", 1)
p.write_text(s,encoding="utf-8")
p=ROOT/"tests/test_pyside6_smoke.py"; t=p.read_text(encoding="utf-8")
anchor='''            self.assertTrue(window.start_dub_btn.isEnabled())
            window.close()
'''
repl='''            self.assertTrue(window.start_dub_btn.isEnabled())
            self.assertEqual(window.audio_input_selector.currentData(), "iptv")
            self.assertFalse(window.microphone_device.isEnabled())
            window.audio_input_selector.setCurrentIndex(1)
            self.assertEqual(window.audio_input_selector.currentData(), "system_audio")
            self.assertFalse(window.streams.isEnabled())
            window.audio_input_selector.setCurrentIndex(2)
            self.assertTrue(window.microphone_device.isEnabled())
            window.audio_input_selector.setCurrentIndex(0)
            self.assertTrue(window.streams.isEnabled())
            window.close()
'''
if "window.audio_input_selector.currentData()" not in t:
 if anchor not in t: raise SystemExit("GUI test anchor missing")
 t=t.replace(anchor,repl,1)
p.write_text(t,encoding="utf-8")
(ROOT/"VERSION").write_text("0.56.21\n",encoding="utf-8")
patch("scripts/restore_source_bundle.ps1",'BundleVersion = "0.56.20"','BundleVersion = "0.56.21"')
patch("packaging/LiveDubbing.iss",'AppVersion "0.56.20"','AppVersion "0.56.21"')
p=ROOT/"README.md"; t=p.read_text(encoding="utf-8").replace("**Version: 0.56.20**","**Version: 0.56.21**",1).replace("### Validation snapshot (v0.56.20)","### Validation snapshot (v0.56.21)",1)
if "### v0.56.21 audio input selector" not in t:
 t+="\n\n### v0.56.21 audio input selector\n- Add IPTV, Windows system-audio loopback, and microphone choices to the desktop UI.\n- Local inputs bypass IPTV probing and use the shared dubbing controller.\n- WASAPI loopback captures the default playback device but does not independently mute or duck the source application.\n- Physical device capture and microphone feedback still require manual verification.\n"
p.write_text(t,encoding="utf-8")
p=ROOT/"CHANGELOG.md"; t=p.read_text(encoding="utf-8")
if not t.startswith("### v0.56.21"):
 t="### v0.56.21\n- Add IPTV, Windows system-audio loopback, and microphone choices to the desktop UI.\n- Route local capture modes into the shared dubbing controller and add GUI selector smoke coverage.\n- No automatic source-app ducking is claimed for WASAPI loopback.\n\n"+t
p.write_text(t,encoding="utf-8")
print("v0.56.21 patch applied")
