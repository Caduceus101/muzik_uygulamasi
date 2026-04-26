import 'dart:io';
import 'package:flutter/material.dart';
import 'package:muzik_uygulamasi/data/models/song_model.dart';
import 'package:muzik_uygulamasi/data/services/download_service.dart';
import 'package:muzik_uygulamasi/data/services/hive_service.dart';

class HomeViewModel extends ChangeNotifier {
  final DownloadService _downloadService = DownloadService();
  final HiveService _hiveService = HiveService();

  List<SongModel> _songs = [];
  List<SongModel> get songs => _songs;

  bool _isDownloading = false;
  bool get isDownloading => _isDownloading;

  // Ekranda gösterilecek canlı durum mesajı
  String _liveStatus = "";
  String get liveStatus => _liveStatus;

  HomeViewModel() {
    loadSongs();
  }

  void loadSongs() {
    _songs = _hiveService.getAllSongs();
    notifyListeners();
  }

  void _updateStatus(String status) {
    _liveStatus = status;
    notifyListeners();
  }

  Future<void> downloadAndSave(String url) async {
    if (url.trim().isEmpty) {
      _updateStatus("Lütfen bir link girin.");
      return;
    }

    _isDownloading = true;
    _updateStatus("Başlıyor...");

    try {
      // İşlemi başlat ve anlık durumu ekrana yansıt
      String? filePath = await _downloadService.downloadAudio(
        url,
        _updateStatus,
      );

      if (filePath != null) {
        String fileName = filePath.split('/').last.replaceAll('.mp3', '');
        final newSong = SongModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: fileName,
          filePath: filePath,
        );
        await _hiveService.saveSong(newSong);
        loadSongs();
        _updateStatus("Şarkı listeye eklendi!");
      }
    } catch (e) {
      _updateStatus("Kilitlendi: $e");
    } finally {
      _isDownloading = false;
      notifyListeners();
    }
  }

  Future<void> deleteSong(String id) async {
    try {
      final song = _songs.firstWhere((s) => s.id == id);
      final file = File(song.filePath);
      if (await file.exists()) {
        await file.delete();
      }
      await _hiveService.deleteSong(id);
      loadSongs();
    } catch (e) {
      print("Silme Hatası: $e");
    }
  }
}
