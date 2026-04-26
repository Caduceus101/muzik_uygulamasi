import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:muzik_uygulamasi/features/home/viewmodel/home_viewmodel.dart';
import 'package:muzik_uygulamasi/features/player/viewmodel/player_viewmodel.dart';

class HomeView extends StatelessWidget {
  final TextEditingController _urlController = TextEditingController();

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.watch<HomeViewModel>();
    final playerViewModel = context.watch<PlayerViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Müzik İndirici',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // URL Giriş ve İndirme Alanı
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _urlController,
                    decoration: InputDecoration(
                      hintText: 'YouTube URL yapıştır...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: homeViewModel.isDownloading
                        ? null
                        : () {
                            FocusScope.of(context).unfocus();
                            homeViewModel.downloadAndSave(_urlController.text);
                            _urlController.clear();
                          },
                    child: homeViewModel.isDownloading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Icon(Icons.download),
                  ),
                ),
              ],
            ),
          ),

          // CANLI DURUM TAKİBİ (RÖNTGEN EKRANI)
          if (homeViewModel.liveStatus.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: homeViewModel.liveStatus.contains("HATA")
                      ? Colors.redAccent.withOpacity(0.1)
                      : Colors.greenAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      homeViewModel.liveStatus.contains("HATA")
                          ? Icons.error_outline
                          : Icons.info_outline,
                      size: 16,
                      color: homeViewModel.liveStatus.contains("HATA")
                          ? Colors.redAccent
                          : Colors.greenAccent,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      homeViewModel.liveStatus,
                      style: TextStyle(
                        color: homeViewModel.liveStatus.contains("HATA")
                            ? Colors.redAccent
                            : Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Geçmiş İndirilenler',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Şarkı Listesi
          Expanded(
            child: homeViewModel.songs.isEmpty
                ? const Center(child: Text('Henüz müzik indirilmedi.'))
                : ListView.builder(
                    itemCount: homeViewModel.songs.length,
                    itemBuilder: (context, index) {
                      final song = homeViewModel.songs[index];
                      final isPlayingNow =
                          playerViewModel.currentSong?.id == song.id;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: Icon(
                            isPlayingNow
                                ? Icons.multitrack_audio
                                : Icons.music_note,
                            color: isPlayingNow
                                ? Theme.of(context).colorScheme.primary
                                : null,
                          ),
                          title: Text(
                            song.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: isPlayingNow
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          onTap: () => playerViewModel.playSong(song),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.redAccent,
                            ),
                            onPressed: () {
                              homeViewModel.deleteSong(song.id);
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Alt Oynatıcı Çubuğu (DÜZELTİLEN KISIM)
          if (playerViewModel.currentSong != null)
            Container(
              // Üstten, sağdan, soldan 16 boşluk.
              // Alttan ise 16 + Telefonun alt navigasyon barı kalınlığı kadar boşluk!
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                16 + MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      playerViewModel.currentSong!.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      TextButton(
                        onPressed: playerViewModel.changeSpeed,
                        child: Text(
                          '${playerViewModel.currentSpeed}x',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          playerViewModel.isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_fill,
                        ),
                        iconSize: 42,
                        color: Theme.of(context).colorScheme.primary,
                        onPressed: playerViewModel.togglePlay,
                      ),
                      IconButton(
                        icon: const Icon(Icons.skip_next),
                        iconSize: 32,
                        onPressed: () =>
                            playerViewModel.playNext(homeViewModel.songs),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
