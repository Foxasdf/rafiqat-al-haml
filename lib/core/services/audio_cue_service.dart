import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

/// Offline audio + gentle haptic cue helper for guided workouts and Kegels.
class AudioCueService {
  AudioCueService();

  AudioPlayer? _player;
  bool audioEnabled = true;
  bool hapticsEnabled = true;

  AudioPlayer _ensurePlayer() {
    final existing = _player;
    if (existing != null) return existing;
    final p = AudioPlayer();
    p.setReleaseMode(ReleaseMode.stop);
    p.setPlayerMode(PlayerMode.lowLatency);
    _player = p;
    return p;
  }

  Future<void> playTick() async {
    if (hapticsEnabled) await HapticFeedback.selectionClick();
    if (audioEnabled) await _playAsset('audio/tick.wav');
  }

  Future<void> playStart() async {
    if (hapticsEnabled) await HapticFeedback.mediumImpact();
    if (audioEnabled) await _playAsset('audio/start_chime.wav');
  }

  Future<void> playRest() async {
    if (hapticsEnabled) await HapticFeedback.lightImpact();
    if (audioEnabled) await _playAsset('audio/rest_chime.wav');
  }

  Future<void> playKegelContract() async {
    if (hapticsEnabled) await HapticFeedback.mediumImpact();
    if (audioEnabled) await _playAsset('audio/kegel_contract.wav');
  }

  Future<void> playKegelRelease() async {
    if (hapticsEnabled) await HapticFeedback.lightImpact();
    if (audioEnabled) await _playAsset('audio/kegel_release.wav');
  }

  Future<void> playComplete() async {
    if (hapticsEnabled) {
      await HapticFeedback.mediumImpact();
    }
    if (audioEnabled) await _playAsset('audio/complete_chime.wav');
  }

  Future<void> _playAsset(String path) async {
    try {
      final player = _ensurePlayer();
      await player.stop();
      await player.play(AssetSource(path), volume: 0.75);
    } catch (_) {
      // Never crash a workout on headless/test devices without audio hardware.
    }
  }

  Future<void> dispose() async {
    await _player?.dispose();
    _player = null;
  }
}
