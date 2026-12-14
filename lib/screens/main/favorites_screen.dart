import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';
import '../../models/music_models.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SpotibaiHeaderLogo(),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Favorites', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                Icon(Icons.more_horiz, color: AppColors.linkBlue),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.cardGreenStart, AppColors.cardGreenEnd],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      MockMusicData.songs[0].coverUrl,
                      width: 68,
                      height: 68,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOUR COLLECTION',
                          style: TextStyle(fontSize: 9, color: Colors.white70),
                        ),
                        const Text(
                          'Liked songs',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        const Text(
                          '128 tracks • Updated today',
                          style: TextStyle(fontSize: 10, color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.shuffle_rounded, size: 14, color: Colors.black),
                                SizedBox(width: 4),
                                Text(
                                  'Shuffle play',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Recently added', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text('Sort', style: TextStyle(fontSize: 11, color: AppColors.primaryGreen)),
              ],
            ),
            const SizedBox(height: 10),
            ...MockMusicData.songs.map((song) {
              return ListTile(
                onTap: () => Navigator.pushNamed(context, '/now-playing'),
                contentPadding: EdgeInsets.zero,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(song.coverUrl, width: 44, height: 44, fit: BoxFit.cover),
                ),
                title: Text(song.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: Text(song.artist, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(song.duration, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                    const SizedBox(width: 10),
                    const Icon(Icons.favorite_border_rounded, color: AppColors.primaryGreen, size: 18),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
