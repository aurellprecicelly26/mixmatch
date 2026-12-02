import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../widgets/common/empty_state.dart';

/// Halaman awal Outfit History (Fase 10).
class OutfitHistoryScreen extends StatelessWidget {
  const OutfitHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.historyTitle),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: EmptyState(
            icon: Icons.history_rounded,
            title: 'Belum Ada Riwayat Pemakaian',
            description:
                'Outfit yang pernah kamu gunakan akan tercatat di sini agar kamu tidak memakai kombinasi yang sama terlalu sering.',
          ),
        ),
      ),
    );
  }
}
