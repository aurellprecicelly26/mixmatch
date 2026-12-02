import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../widgets/common/app_button.dart';

/// Halaman awal Smart Outfit Recommendation sesuai PRD Bagian 6.3 & 13.
class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  String _selectedActivity = 'Kuliah';
  String _selectedWeather = 'Panas';
  String _selectedStyle = 'Casual';

  final List<String> _activities = ['Kuliah', 'Kerja', 'Santai', 'Acara', 'Olahraga'];
  final List<String> _weathers = ['Panas', 'Sejuk', 'Dingin', 'Mendung', 'Hujan'];
  final List<String> _styles = ['Casual', 'Formal', 'Semi-formal', 'Sporty'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.recommendationTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih preferensi untuk mendapatkan rekomendasi kombinasi outfit dari lemarimu.',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: 20),
            _buildChipSection(
              title: 'Aktivitas',
              options: _activities,
              selected: _selectedActivity,
              onSelect: (val) => setState(() => _selectedActivity = val),
            ),
            const SizedBox(height: 18),
            _buildChipSection(
              title: 'Cuaca',
              options: _weathers,
              selected: _selectedWeather,
              onSelect: (val) => setState(() => _selectedWeather = val),
            ),
            const SizedBox(height: 18),
            _buildChipSection(
              title: 'Gaya Berpakaian',
              options: _styles,
              selected: _selectedStyle,
              onSelect: (val) => setState(() => _selectedStyle = val),
            ),
            const SizedBox(height: 28),
            AppButton(
              label: AppStrings.homeRecommendationAction,
              icon: const Icon(Icons.auto_awesome, size: 18),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Preferensi dipilih ($_selectedActivity • $_selectedWeather • $_selectedStyle). Integrasi Gemini AI akan aktif di Fase 8.',
                    ),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChipSection({
    required String title,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelect,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final bool isSelected = option == selected;
            return ChoiceChip(
              label: Text(option),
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
              onSelected: (_) => onSelect(option),
            );
          }).toList(),
        ),
      ],
    );
  }
}
