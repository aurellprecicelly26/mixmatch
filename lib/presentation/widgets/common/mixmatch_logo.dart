import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

/// Logo identitas visual MixMatch bernuansa minimalis cream dan cokelat.
class MixMatchLogo extends StatelessWidget {
  const MixMatchLogo({
    super.key,
    this.size = 88,
    this.showTitle = true,
    this.showTagline = true,
  });

  final double size;
  final bool showTitle;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.16),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.checkroom_rounded,
                size: size * 0.52,
                color: AppColors.surface,
              ),
              Positioned(
                right: size * 0.16,
                bottom: size * 0.16,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.softBeige,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.auto_awesome,
                    size: size * 0.16,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showTitle) ...[
          const SizedBox(height: 16),
          const Text(AppStrings.appName, style: AppTextStyles.displayLarge),
        ],
        if (showTagline) ...[
          const SizedBox(height: 6),
          const Text(
            AppStrings.tagline,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ],
    );
  }
}
