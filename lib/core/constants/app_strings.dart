/// Kumpulan teks antarmuka Bahasa Indonesia untuk MixMatch.
abstract final class AppStrings {
  static const String appName = 'MixMatch';
  static const String tagline = 'Your Wardrobe, Your Style.';
  static const String appSubtitle =
      'Atur lemari digitalmu, padukan koleksi pakaian yang ada, dan temukan outfit terbaik setiap hari.';

  // Navigasi Utama (5 Menu sesuai PRD)
  static const String navHome = 'Home';
  static const String navWardrobe = 'Wardrobe';
  static const String navCreate = 'Create';
  static const String navCalendar = 'Calendar';
  static const String navProfile = 'Profile';

  // Login
  static const String loginWelcome = 'Selamat Datang di MixMatch';
  static const String loginButtonGoogle = 'Masuk dengan Google';
  static const String loginGuestPreview = 'Lihat Tampilan Awal (Mode Preview)';
  static const String loginAuthNotice =
      'Autentikasi Google akan dihubungkan pada tahap integrasi Supabase (Fase 5).';

  // Home
  static const String homeGreetingSub = 'Siap tampil rapi dan nyaman hari ini?';
  static const String homeRecommendationTitle = 'Rekomendasi Outfit Hari Ini';
  static const String homeRecommendationDesc =
      'Dapatkan ide padu padan pakaian dari lemarimu sesuai aktivitas dan cuaca.';
  static const String homeRecommendationAction = 'Cari Rekomendasi';
  static const String homeQuickAccess = 'Akses Cepat';
  static const String homeFavoritesTitle = 'Outfit Favorit';
  static const String homeFavoritesEmptyTitle = 'Belum ada outfit favorit';
  static const String homeFavoritesEmptyDesc =
      'Simpan kombinasi outfit kesukaanmu agar mudah dipakai kembali.';

  // Halaman Lainnya
  static const String wardrobeTitle = 'My Wardrobe';
  static const String createOutfitTitle = 'Create Outfit';
  static const String recommendationTitle = 'Rekomendasi Outfit';
  static const String calendarTitle = 'Outfit Calendar';
  static const String favoritesTitle = 'Favorites';
  static const String historyTitle = 'Outfit History';
  static const String profileTitle = 'Profile & Settings';

  // Kategori Pakaian sesuai PRD
  static const List<String> wardrobeCategories = [
    'Semua',
    'Atasan',
    'Bawahan',
    'Outer',
    'Alas Kaki',
    'Aksesori',
  ];
}
