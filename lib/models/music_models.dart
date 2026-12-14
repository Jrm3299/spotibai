class Song {
  final String title;
  final String artist;
  final String duration;
  final String coverUrl;
  final bool isFavorite;

  const Song({
    required this.title,
    required this.artist,
    required this.duration,
    required this.coverUrl,
    this.isFavorite = true,
  });
}

class PlaylistItem {
  final String title;
  final String subtitle;
  final String coverUrl;

  const PlaylistItem({
    required this.title,
    required this.subtitle,
    required this.coverUrl,
  });
}

class MockMusicData {
  static const List<Song> songs = [
    Song(
      title: 'Dance With Me',
      artist: 'Bruno Bars',
      duration: '3:26',
      coverUrl: 'assets/images/dance_with_me.jpg',
    ),
    Song(
      title: 'Pluto Projector',
      artist: 'Rex County',
      duration: '4:11',
      coverUrl: 'assets/images/pluto_projector.jpg',
    ),
    Song(
      title: 'Kung Tayo',
      artist: 'Skusta Clee',
      duration: '3:42',
      coverUrl: 'assets/images/kung_tayo.jpg',
    ),
    Song(
      title: 'Beep Beep Ang Sabi Ng Jeep',
      artist: 'Willie',
      duration: '2:58',
      coverUrl: 'assets/images/beep_beep.jpg',
    ),
  ];

  static const List<PlaylistItem> playlists = [
    PlaylistItem(
      title: 'Soft Focus',
      subtitle: '24 songs',
      coverUrl: 'assets/images/soft_focus.jpg',
    ),
    PlaylistItem(
      title: 'Late Night Drive',
      subtitle: '31 songs',
      coverUrl: 'assets/images/kung_tayo.jpg',
    ),
    PlaylistItem(
      title: 'On Repeat',
      subtitle: '18 songs',
      coverUrl: 'assets/images/dance_with_me.jpg',
    ),
    PlaylistItem(
      title: 'Sunday Reset',
      subtitle: '42 songs',
      coverUrl: 'assets/images/pluto_projector.jpg',
    ),
  ];
}
