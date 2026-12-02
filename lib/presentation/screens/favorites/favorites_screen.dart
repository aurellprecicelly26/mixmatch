import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../widgets/common/empty_state.dart';

/// Halaman awal Favorites (Fase 9).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favoritesTitle),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: EmptyState(
            icon: Icons.favorite_border_rounded,
            title: AppStrings.homeFavoritesEmptyTitle,
            description: AppStrings.homeFavoritesEmptyDesc,
          ),
        ),
      ),
    );
  }
}
