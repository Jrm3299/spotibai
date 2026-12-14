import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SpotibaiHeaderLogo(showTagline: false),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                Icon(Icons.settings_outlined, color: AppColors.primaryGreen),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.cardGreenStart, AppColors.cardGreenEnd],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Yem',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const Text(
                    'SPOTIBAI PREMIUM',
                    style: TextStyle(fontSize: 9, letterSpacing: 1.0, color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statItem('18', 'Playlists'),
                      _statItem('126', 'Followers'),
                      _statItem('842', 'Minutes'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Your account',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            _accountOption(
              Icons.person_outline_rounded,
              'Personal details',
              'Name, email and profile photo',
            ),
            _accountOption(
              Icons.download_for_offline_outlined,
              'Downloads',
              'Offline music and storage',
            ),
            _accountOption(
              Icons.notifications_none_rounded,
              'Notifications',
              'Your listening updates',
            ),
            _accountOption(
              Icons.settings_outlined,
              'Settings',
              'Playback and app preferences',
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String count, String label) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
      ],
    );
  }

  Widget _accountOption(IconData icon, String title, String subtitle) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 2),
      leading: CircleAvatar(
        backgroundColor: AppColors.surface,
        child: Icon(icon, color: AppColors.primaryGreen, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textGrey),
    );
  }
}
