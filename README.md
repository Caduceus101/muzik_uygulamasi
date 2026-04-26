#  Flutter YouTube Music Downloader

Bu proje, YouTube üzerindeki videoları yüksek kaliteli ses dosyası (MP4/M4A) olarak doğrudan cihaza indiren ve çevrimdışı oynatılmasını sağlayan gelişmiş bir Flutter müzik uygulamasıdır. 

Sıradan indiricilerin aksine,özel "Chrome Kamuflajı (User-Agent)" ve "Kör Nokta (Muxed Format)" taktiklerini kullanır.

##  Öne Çıkan Özellikler

* ** Engelsiz İndirme Motoru:** YouTube bot korumalarını aşarak kesintisiz ve hızlı indirme sağlar.
* ** Canlı Durum Takibi (Röntgen Ekranı):** İndirme işleminin her aşamasını (Bağlanılıyor, Format Seçiliyor, % İndirme Yüzdesi) anlık olarak ekrana yansıtır.
* ** Yerel Depolama:** İndirilen şarkılar `Hive` veritabanı ile cihazda güvenle saklanır ve internet olmadan erişilebilir.
* ** Gelişmiş Müzik Çalar:** `just_audio` altyapısı ile arka planda çalma, oynatma hızını değiştirme (1.0x, 1.25x, 1.5x) ve şarkı atlama özellikleri sunar.
* ** Kusursuz Arayüz:** Modern tasarım ve cihazın alt gezinme çubuklarıyla (Navigation Bar) çakışmayan "Safe Area" destekli dinamik müzik çalar barı.

##  Kullanılan Teknolojiler

* **Framework:** Flutter / Dart
* **YouTube Veri Çekimi:** `youtube_explode_dart`
* **Medya Oynatıcı:** `just_audio`
* **Yerel Veritabanı:** `hive`, `hive_flutter`
* **Dosya Yönetimi:** `path_provider`
* **Durum Yönetimi (State Management):** `provider`

##  Kurulum ve Çalıştırma

1. Projeyi bilgisayarınıza klonlayın:
   ```bash
   git clone [https://github.com/KULLANICI_ADINIZ/muzik_uygulamasi.git](https://github.com/KULLANICI_ADINIZ/muzik_uygulamasi.git)

   ⚠️ Yasal Uyarı
Bu uygulama yalnızca eğitim amaçlı ve kişisel kullanım için geliştirilmiştir. Telif hakkıyla korunan materyallerin izinsiz indirilmesi ve dağıtılması kullanıcının kendi sorumluluğundadır.