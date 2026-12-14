import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';
import '../../models/music_models.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedChip = 0;
  final List<String> _filters = ['Playlists', 'Albums', 'Artists'];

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
              children: [
                const Text(
                  'Your library',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 18, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: List.generate(_filters.length, (index) {
                final isSelected = _selectedChip == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(_filters[index]),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedChip = index),
                    selectedColor: AppColors.primaryGreen,
                    backgroundColor: AppColors.surface,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide.none,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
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
                      MockMusicData.playlists[1].coverUrl,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'CURATED FOR YOU',
                        style: TextStyle(fontSize: 9, color: Colors.white70),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'After Hours',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '31 songs • 2 hr 14 min',
                        style: TextStyle(fontSize: 11, color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Your playlists', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text('Edit', style: TextStyle(fontSize: 11, color: AppColors.primaryGreen)),
              ],
            ),
            const SizedBox(height: 10),
            ...MockMusicData.playlists.map((item) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(item.coverUrl, width: 46, height: 46, fit: BoxFit.cover),
                ),
                title: Text(item.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: Text(item.subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                trailing: const Icon(Icons.more_horiz, color: AppColors.textGrey),
              );
            }),
          ],
        ),
      ),
    );
  }
}
