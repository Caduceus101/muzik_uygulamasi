import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:muzik_uygulamasi/data/models/song_model.dart';
import 'package:muzik_uygulamasi/data/services/player_service.dart';

class PlayerViewModel extends ChangeNotifier {
  final PlayerService _playerService = PlayerService();

  SongModel? _currentSong;
  SongModel? get currentSong => _currentSong;

  bool _isPlaying = false;
  bool get isPlaying => _isPlaying;

  double _currentSpeed = 1.0;
  double get currentSpeed => _currentSpeed;

  PlayerViewModel() {
    _playerService.playerStateStream.listen((state) {
      _isPlaying = state.playing;
      notifyListeners();
    });
  }

  void playSong(SongModel song) async {
    _currentSong = song;
    notifyListeners();
    await _playerService.playSong(song.filePath);
  }

  void togglePlay() {
    if (_isPlaying) {
      _playerService.pause();
    } else {
      _playerService.resume();
    }
  }

  void changeSpeed() {
    if (_currentSpeed == 1.0) {
      _currentSpeed = 1.25;
    } else if (_currentSpeed == 1.25) {
      _currentSpeed = 1.5;
    } else if (_currentSpeed == 1.5) {
      _currentSpeed = 0.75;
    } else {
      _currentSpeed = 1.0;
    }
    _playerService.setSpeed(_currentSpeed);
    notifyListeners();
  }

  void playNext(List<SongModel> allSongs) {
    if (_currentSong == null || allSongs.isEmpty) return;

    int currentIndex = allSongs.indexWhere((s) => s.id == _currentSong!.id);
    if (currentIndex != -1 && currentIndex < allSongs.length - 1) {
      playSong(allSongs[currentIndex + 1]);
    } else {
      playSong(allSongs.first);
    }
  }
}
