import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  bool _isSfxEnabled = true;

  // Initialize audio service
  Future<void> initialize() async {
    // Basit initialization - sadece ses efektleri için
  }

  // Kart çevirme sesi
  void playCardFlip() {
    if (!_isSfxEnabled) return;
    SystemSound.play(SystemSoundType.click);
  }

  // Kart eşleşme sesi
  void playCardMatch() {
    if (!_isSfxEnabled) return;
    // Çift ses - eşleşme göstergesi
    SystemSound.play(SystemSoundType.alert);
    Future.delayed(const Duration(milliseconds: 100), () {
      SystemSound.play(SystemSoundType.alert);
    });
  }

  // Oyun tamamlanma sesi
  void playGameComplete() {
    if (!_isSfxEnabled) return;
    // Başarı sesi
    SystemSound.play(SystemSoundType.alert);
  }

  // Ses efektlerini aç/kapat
  void toggleSfx() {
    _isSfxEnabled = !_isSfxEnabled;
  }

  bool get isSfxEnabled => _isSfxEnabled;

  // Cleanup
  void dispose() {
    // Basit cleanup
  }
}

// Riverpod provider for audio service
final audioServiceProvider = Provider<AudioService>((ref) {
  return AudioService();
});

// Provider for sound effects state
final sfxStateProvider = StateNotifierProvider<SfxStateNotifier, bool>((ref) {
  return SfxStateNotifier();
});

class SfxStateNotifier extends StateNotifier<bool> {
  SfxStateNotifier() : super(true);

  void toggleSfx() {
    state = !state;
    AudioService().toggleSfx();
  }
}
