import 'dart:io';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:path_provider/path_provider.dart';

class DownloadService {
  final YoutubeExplode _yt = YoutubeExplode();

  Future<String?> downloadAudio(
    String videoUrl,
    Function(String) onStatus,
  ) async {
    try {
      onStatus("1. Link hazırlanıyor...");

      String cleanUrl = videoUrl.trim();
      if (cleanUrl.contains('?si=')) cleanUrl = cleanUrl.split('?si=').first;
      if (cleanUrl.contains('&si=')) cleanUrl = cleanUrl.split('&si=').first;

      onStatus("2. YouTube'a bağlanılıyor...");
      var videoId = VideoId(cleanUrl);
      var manifest = await _yt.videos.streamsClient
          .getManifest(videoId)
          .timeout(const Duration(seconds: 15));

      onStatus("3. Anti-Bot aşılıyor (Kör Nokta)...");

      // İŞTE BÜYÜK HİLE BURADA: Sadece ses yerine, eski usul Video+Ses (Muxed) formatını istiyoruz.
      // YouTube bu formatı bot korumasına sokmuyor, su gibi akıtıyor!
      var streamInfo = manifest.muxed.withHighestBitrate();

      var video = await _yt.videos.get(videoId);
      var cleanTitle = video.title.replaceAll(RegExp(r'[\\/:*?"<>|]'), ' ');

      onStatus("4. Hafızada yer açılıyor...");
      var dir = await getApplicationDocumentsDirectory();

      // Video da indirdiğimiz için dosyayı MP4 olarak kaydediyoruz (Müzik çalarımız arkada sorunsuz oynatır)
      var filePath = '${dir.path}/$cleanTitle.mp4';
      var file = File(filePath);

      onStatus("5. İNDİRİLİYOR... (Engelsiz Hat)");

      // Paketin kendi güvenilir indiricisine geri dönüyoruz çünkü bu formatta 403 yemeyeceğiz
      var audioStream = _yt.videos.streamsClient.get(streamInfo);
      var fileStream = file.openWrite();

      var totalBytes = streamInfo.size.totalBytes;
      var downloadedBytes = 0;

      await for (var data in audioStream) {
        downloadedBytes += data.length;
        fileStream.add(data);

        if (totalBytes > 0) {
          var progress = ((downloadedBytes / totalBytes) * 100).toStringAsFixed(
            1,
          );
          onStatus("5. İNDİRİLİYOR... %$progress");
        } else {
          onStatus("5. İNDİRİLİYOR... ${downloadedBytes ~/ 1024} KB");
        }
      }

      await fileStream.flush();
      await fileStream.close();

      onStatus("6. İşlem Başarılı!");
      return filePath;
    } catch (e) {
      onStatus("HATA: $e");
      print("İNDİRME MOTORU HATASI: $e");
      return null;
    }
  }

  void dispose() {
    _yt.close();
  }
}
