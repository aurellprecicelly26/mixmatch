import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../widgets/common/empty_state.dart';

/// Halaman awal My Wardrobe (Fase 6 akan menghubungkan upload foto & database).
class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  int _selectedCategoryIndex = 0;

  void _showPendingFeatureNotice(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature akan diaktifkan pada Fase 6 (Digital Wardrobe).'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.wardrobeTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          children: [
            TextField(
              readOnly: true,
              onTap: () => _showPendingFeatureNotice(context, 'Pencarian pakaian'),
              decoration: const InputDecoration(
                hintText: 'Cari pakaian berdasarkan nama atau warna...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: AppStrings.wardrobeCategories.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final bool isSelected = index == _selectedCategoryIndex;
                  return ChoiceChip(
                    label: Text(AppStrings.wardrobeCategories[index]),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide(
                      color: isSelected ? AppColors.primary : AppColors.border,
                    ),
                    labelStyle: AppTextStyles.bodySmall.copyWith(
                      color: isSelected ? AppColors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: EmptyState(
                  icon: Icons.checkroom_outlined,
                  title: 'Lemari Digital Masih Kosong',
                  description:
                      'Tambahkan foto pakaianmu dari galeri atau kamera untuk mulai menyusun koleksi di kategori ${AppStrings.wardrobeCategories[_selectedCategoryIndex]}.',
                  actionLabel: 'Tambah Pakaian',
                  onAction: () =>
                      _showPendingFeatureNotice(context, 'Tambah pakaian'),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPendingFeatureNotice(context, 'Tambah pakaian'),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
