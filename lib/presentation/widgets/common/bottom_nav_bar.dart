import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

/// Navigasi bawah 5 menu utama sesuai PRD MixMatch:
/// Home, Wardrobe, Create, Calendar, dan Profile.
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.softBeige,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: AppColors.textSecondary),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primaryDark),
            label: AppStrings.navHome,
          ),
          NavigationDestination(
            icon: Icon(Icons.checkroom_outlined, color: AppColors.textSecondary),
            selectedIcon: Icon(Icons.checkroom_rounded, color: AppColors.primaryDark),
            label: AppStrings.navWardrobe,
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline_rounded, color: AppColors.textSecondary),
            selectedIcon: Icon(Icons.add_circle_rounded, color: AppColors.primaryDark),
            label: AppStrings.navCreate,
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined, color: AppColors.textSecondary),
            selectedIcon: Icon(Icons.calendar_today_rounded, color: AppColors.primaryDark),
            label: AppStrings.navCalendar,
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded, color: AppColors.textSecondary),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primaryDark),
            label: AppStrings.navProfile,
          ),
        ],
      ),
    );
  }
}
