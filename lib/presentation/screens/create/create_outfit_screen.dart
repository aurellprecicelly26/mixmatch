import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/outfit/outfit_slot.dart';

/// Halaman awal Create Outfit (Mix & Match manual sesuai PRD & Fase 7).
class CreateOutfitScreen extends StatelessWidget {
  const CreateOutfitScreen({super.key});

  void _showPendingFeatureNotice(BuildContext context, String slotName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pemilihan item $slotName dari Wardrobe akan aktif pada Fase 7.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<({String name, IconData icon})> slots = [
      (name: 'Atasan', icon: Icons.dry_cleaning_rounded),
      (name: 'Bawahan', icon: Icons.accessibility_new_rounded),
      (name: 'Outer', icon: Icons.layers_outlined),
      (name: 'Alas Kaki', icon: Icons.hiking_rounded),
      (name: 'Aksesori', icon: Icons.watch_outlined),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.createOutfitTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.style_outlined,
                    size: 46,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Preview Kombinasi Outfit',
                    style: AppTextStyles.titleMedium,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Pilih minimal 1 pakaian dari slot di bawah ini',
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Slot Kategori', style: AppTextStyles.titleLarge),
            const SizedBox(height: 12),
            ...slots.map(
              (slot) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OutfitSlot(
                  category: slot.name,
                  icon: slot.icon,
                  onTap: () => _showPendingFeatureNotice(context, slot.name),
                ),
              ),
            ),
            const SizedBox(height: 12),
            AppButton(
              label: 'Simpan Outfit',
              onPressed: () =>
                  _showPendingFeatureNotice(context, 'Simpan Outfit'),
            ),
          ],
        ),
      ),
    );
  }
}
