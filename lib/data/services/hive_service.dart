import 'package:hive_flutter/hive_flutter.dart';
import 'package:muzik_uygulamasi/data/models/song_model.dart';

class HiveService {
  final String boxName = 'songsBox';

  Future<void> saveSong(SongModel song) async {
    var box = Hive.box<SongModel>(boxName);
    await box.put(song.id, song);
  }

  List<SongModel> getAllSongs() {
    var box = Hive.box<SongModel>(boxName);
    return box.values.toList();
  }

  Future<void> deleteSong(String id) async {
    var box = Hive.box<SongModel>(boxName);
    await box.delete(id);
  }
}
