import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trending = ['Late night drive', 'Indie essentials', 'Slow mornings'];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SpotibaiHeaderLogo(showTagline: false),
            const SizedBox(height: 18),
            const Text(
              'Search',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Songs, artists, albums',
                hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textGrey),
                filled: true,
                fillColor: AppColors.inputFill,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Browse all',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.2,
              children: [
                _categoryTile('Chill', AppColors.chillCyan),
                _categoryTile('Focus', AppColors.focusMint),
                _categoryTile('Workout', AppColors.workoutLime),
                _categoryTile('New releases', AppColors.newReleasesSlate),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Trending now', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text('View all', style: TextStyle(fontSize: 11, color: AppColors.linkBlue)),
              ],
            ),
            const SizedBox(height: 14),
            ...List.generate(trending.length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Text(
                      '0${i + 1}',
                      style: const TextStyle(
                        color: AppColors.primaryGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        trending[i],
                        style: const TextStyle(fontSize: 13, color: AppColors.textWhite),
                      ),
                    ),
                    const Icon(Icons.search_rounded, color: AppColors.textGrey, size: 18),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _categoryTile(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Colors.white,
            ),
          ),
          const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 18),
        ],
      ),
    );
  }
}
