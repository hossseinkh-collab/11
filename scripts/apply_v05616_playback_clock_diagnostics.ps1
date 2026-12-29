$ErrorActionPreference='Stop'
$nl=[Environment]::NewLine
$utf8=[System.Text.UTF8Encoding]::new($false)
function W($p,$s){[IO.File]::WriteAllText($p,$s,$utf8)}
$clock=@'
"""Read-only comparison of media position and software PCM output clocks."""
from __future__ import annotations
from dataclasses import dataclass
import math
@dataclass(frozen=True)
class PlaybackClockSnapshot:
    video_position_seconds: float
    audio_consumed_seconds: float
    audio_queue_seconds: float
    audio_queued_edge_seconds: float
    consumed_skew_seconds: float
    queued_edge_skew_seconds: float
    video_clock_source: str = "QtMediaPlayer.position"
    audio_clock_source: str = "QtAudioSink.processedUSecs"
    confidence: str = "software-estimate"
    note: str = "Audio time is Qt/backend consumption plus estimated software queue; it is not a hardware DAC presentation timestamp."
def build_playback_clock_snapshot(video_position_seconds, processed_frames, queued_frames, sample_rate, *, video_clock_source="QtMediaPlayer.position"):
    values=(video_position_seconds,processed_frames,queued_frames,sample_rate)
    if any(isinstance(v,bool) or not isinstance(v,(int,float)) for v in values): return None
    if not all(math.isfinite(float(v)) for v in values): return None
    video,processed,queued,rate=map(float,values)
    if video<0 or processed<0 or queued<0 or rate<=0: return None
    consumed=processed/rate; queue=queued/rate; edge=consumed+queue
    return PlaybackClockSnapshot(video,consumed,queue,edge,consumed-video,edge-video,str(video_clock_source))
'@
W 'src/playback/clock_diagnostics.py' $clock
$qtPath='src/playback/qt_multimedia_backend.py'; $qt=[IO.File]::ReadAllText($qtPath); $qt=[regex]::Replace($qt,"\r?\n",$nl)
if(-not $qt.Contains('import math')){$qt=$qt.Replace('import time'+$nl,'import time'+$nl+'import math'+$nl)}
if(-not $qt.Contains('def media_position_seconds(self):')){
 $pattern='(?m)(?=    @property\s*\r?\n    def elapsed\(self\):)'
 $b=@'
    @property
    def media_position_seconds(self):
        """Qt media timeline position; unavailable for external fallback."""
        if self._external_active or not self._url: return None
        try:
            value=self.player.position()
            if isinstance(value,bool) or not isinstance(value,(int,float)): return None
            value=float(value)
            return value/1000.0 if math.isfinite(value) and value>=0 else None
        except Exception: return None

'@
 if(-not [regex]::IsMatch($qt,$pattern)){throw 'Qt backend insertion anchor missing'}
 $qt=[regex]::Replace($qt,$pattern,[System.Text.RegularExpressions.MatchEvaluator]{param($match) $b + $nl},1)
}
W $qtPath $qt
$sp='src/playback/media_session.py'; $s=[IO.File]::ReadAllText($sp); $s=[regex]::Replace($s,"\r?\n",$nl)
$imp='from .timeline import (SourceTimeline, TimelineError, TimelineSnapshot,'+$nl+'                        AVArrivalSkewMonitor, ArrivalSkewSnapshot)'+$nl
if(-not $s.Contains('from .clock_diagnostics import')){$s=$s.Replace($imp,$imp+'from .clock_diagnostics import PlaybackClockSnapshot, build_playback_clock_snapshot'+$nl)}
$field='    audio_capture_timeline: Optional[TimelineSnapshot] = None'+$nl
if(-not $s.Contains('playback_clock: Optional[PlaybackClockSnapshot]')){$s=$s.Replace($field,$field+'    playback_clock: Optional[PlaybackClockSnapshot] = None'+$nl)}
$pattern='(?m)^\s*return MediaSessionSnapshot\(current_state, _redact_media_url\(url\) if url else None,\r?\n\s*elapsed, timeline, self\.arrival_skew\.snapshot\(\), audio_timeline\)\s*$'
$new=@'
            playback_clock = None
            if current_state == SessionState.DUBBING and self.pcm_coordinator is not None:
                video_position = getattr(self.backend, "media_position_seconds", None)
                try:
                    video_position = video_position() if callable(video_position) else video_position
                    stats = self.pcm_coordinator.stats
                    stats = stats() if callable(stats) else stats
                    if video_position is not None and stats is not None:
                        playback_clock = build_playback_clock_snapshot(
                            video_position, stats.output_processed_frames,
                            stats.output_queued_frames_estimate, stats.sample_rate)
                except Exception:
                    playback_clock = None
            return MediaSessionSnapshot(current_state, _redact_media_url(url) if url else None,
                                       elapsed, timeline, self.arrival_skew.snapshot(), audio_timeline,
                                       playback_clock)
'@
if(-not [regex]::IsMatch($s,$pattern)){throw 'MediaSession snapshot anchor missing'}
$s=[regex]::Replace($s,$pattern,$new,1)
W $sp $s
$ip='src/playback/__init__.py';$i=[IO.File]::ReadAllText($ip);$i=[regex]::Replace($i,"\r?\n",$nl)
if(-not $i.Contains('PlaybackClockSnapshot')){$i+=$nl+'from .clock_diagnostics import PlaybackClockSnapshot, build_playback_clock_snapshot'+$nl+'__all__ += ["PlaybackClockSnapshot", "build_playback_clock_snapshot"]'+$nl;W $ip $i}
$tests=@'
import math
import unittest
from src.playback.clock_diagnostics import build_playback_clock_snapshot
class PlaybackClockDiagnosticsTests(unittest.TestCase):
    def test_consumed_and_queued_edge_skews(self):
        s=build_playback_clock_snapshot(12,48000,9600,48000)
        self.assertAlmostEqual(s.audio_consumed_seconds,1)
        self.assertAlmostEqual(s.audio_queue_seconds,.2)
        self.assertAlmostEqual(s.queued_edge_skew_seconds,-10.8)
        self.assertEqual(s.confidence,"software-estimate")
        self.assertIn("not a hardware DAC",s.note)
    def test_rejects_invalid_values(self):
        for args in ((None,1,1,48000),(1,True,1,48000),(1,1,-1,48000),(1,1,1,0),(math.nan,1,1,48000)):
            self.assertIsNone(build_playback_clock_snapshot(*args))
    def test_zero_clock(self):
        s=build_playback_clock_snapshot(0,0,0,44100)
        self.assertEqual(s.consumed_skew_seconds,0)
if __name__=="__main__": unittest.main()
'@
W 'tests/test_clock_diagnostics.py' $tests
$mt='tests/test_media_session.py';$m=[IO.File]::ReadAllText($mt);$m=[regex]::Replace($m,"\r?\n",$nl)
if(-not $m.Contains('test_dubbing_snapshot_compares_qt_media_position_with_pcm_software_clock')){
 $a='    def test_pcm_coordinator_is_not_detached_when_capture_stop_times_out(self):'+$nl
 $b=@'
    def test_dubbing_snapshot_compares_qt_media_position_with_pcm_software_clock(self):
        class B(FakeBackend):
            media_position_seconds=12.0
        class Stats:
            output_processed_frames=48000
            output_queued_frames_estimate=9600
            sample_rate=48000
        class PCM:
            stats=Stats()
            def attach_controller(self,controller,*,source_channels=1): pass
            def start(self): pass
            def stop(self,*,detach=True): pass
        session=MediaSession(B(),pcm_coordinator=PCM())
        controller=Mock();controller.stop.return_value=True
        session.start_dubbing("clock-source",controller)
        snap=session.snapshot().playback_clock
        self.assertIsNotNone(snap)
        self.assertAlmostEqual(snap.video_position_seconds,12)
        self.assertAlmostEqual(snap.queued_edge_skew_seconds,-10.8)
        self.assertEqual(snap.confidence,"software-estimate")
        self.assertTrue(session.stop())

'@
 if(-not $m.Contains($a)){throw 'MediaSession test anchor missing'};$m=$m.Replace($a,$b+$a);W $mt $m
}
[IO.File]::WriteAllText('VERSION','0.56.16'+$nl,$utf8)
$r=[IO.File]::ReadAllText('scripts/restore_source_bundle.ps1').Replace('BundleVersion = "0.56.15"','BundleVersion = "0.56.16"')
if(-not $r.Contains('BundleVersion = "0.56.16"')){throw 'Restorer version update failed'};W 'scripts/restore_source_bundle.ps1' $r
$iss=[IO.File]::ReadAllText('packaging/LiveDubbing.iss').Replace('AppVersion "0.56.15"','AppVersion "0.56.16"')
if(-not $iss.Contains('AppVersion "0.56.16"')){throw 'Installer version update failed'};W 'packaging/LiveDubbing.iss' $iss
$rd=[regex]::Replace([IO.File]::ReadAllText('README.md'),"\r?\n",$nl).Replace('**Version: 0.56.15**','**Version: 0.56.16**').Replace('### Validation snapshot (v0.56.15)','### Validation snapshot (v0.56.16)')
$rd=$rd.Replace('### Validation snapshot (v0.56.16)'+$nl,'### Validation snapshot (v0.56.16)'+$nl+'- Add read-only comparison of Qt media position, PCM consumed frames and estimated software queue edge.'+$nl+'- Report consumed-clock and queued-edge skew separately; no DAC/display presentation claim or playback scheduling changes.'+$nl);W 'README.md' $rd
$cl=[IO.File]::ReadAllText('CHANGELOG.md')
if(-not $cl.StartsWith('### v0.56.16')){$entry='### v0.56.16'+$nl+'- Add read-only playback clock diagnostics comparing Qt media position with PCM processed frames and estimated queued frames.'+$nl+'- Expose consumed-clock skew and queued-edge skew separately; values are software estimates and do not alter scheduling.'+$nl+'- External FFplay and invalid clock samples produce no comparison; no hardware DAC or display presentation synchronization is claimed.'+$nl+$nl;W 'CHANGELOG.md' ($entry+$cl)}
"Applied v0.56.16 playback clock diagnostics." >> $env:GITHUB_STEP_SUMMARY
