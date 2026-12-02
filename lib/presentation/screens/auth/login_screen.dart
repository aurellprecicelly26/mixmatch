import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../routes/app_router.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/mixmatch_logo.dart';

/// Halaman Login awal sesuai PRD dan Fase 4–5.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _onGoogleSignInPressed(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(AppStrings.loginAuthNotice),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onPreviewPressed(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const Spacer(),
              const MixMatchLogo(size: 92),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Column(
                  children: [
                    Text(
                      AppStrings.loginWelcome,
                      style: AppTextStyles.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      AppStrings.appSubtitle,
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                label: AppStrings.loginButtonGoogle,
                icon: const Icon(Icons.login_rounded, size: 20),
                onPressed: () => _onGoogleSignInPressed(context),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: AppStrings.loginGuestPreview,
                isSecondary: true,
                icon: const Icon(Icons.visibility_outlined, size: 20),
                onPressed: () => _onPreviewPressed(context),
              ),
              const SizedBox(height: 16),
              const Text(
                'Versi Tahap Awal (UI Foundation)',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
