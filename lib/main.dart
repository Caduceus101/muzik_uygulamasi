import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

// TAM YOLLAR KULLANILDI (Kırmızı çizgi hatalarını önlemek için)
import 'package:muzik_uygulamasi/data/models/song_model.dart';
import 'package:muzik_uygulamasi/features/home/view/home_view.dart';
import 'package:muzik_uygulamasi/features/home/viewmodel/home_viewmodel.dart';
import 'package:muzik_uygulamasi/features/player/viewmodel/player_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(SongModelAdapter());
  await Hive.openBox<SongModel>('songsBox');
  
  runApp(
    // Yönetici sınıflarımızı (Provider) tüm uygulamaya dağıtıyoruz
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => PlayerViewModel()),
      ],
      child: const MuzikUygulamasi(),
    ),
  );
}

class MuzikUygulamasi extends StatelessWidget {
  const MuzikUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Müzik Uygulaması',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple, // Modern bir vurgu rengi
      ),
      home: HomeView(), // Uygulama artık bizim yazdığımız ekrandan başlayacak
    );
  }
}