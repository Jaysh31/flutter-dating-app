import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class NavItemData {
  const NavItemData({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Bottom navigation:
/// Home, Date Now, Admirers, Chat, Events.
///
/// The navigation bar remains WHITE at all times.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<NavItemData> items = [
    NavItemData(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    NavItemData(
      icon: Icons.play_circle_outline,
      activeIcon: Icons.play_circle_fill_rounded,
      label: 'Date Now',
    ),
    NavItemData(
      icon: Icons.favorite_border_rounded,
      activeIcon: Icons.favorite_rounded,
      label: 'Admirers',
    ),
    NavItemData(
      icon: Icons.chat_bubble_outline_rounded,
      activeIcon: Icons.chat_bubble_rounded,
      label: 'Chat',
    ),
    NavItemData(
      icon: Icons.event_outlined,
      activeIcon: Icons.event_rounded,
      label: 'Events',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: Container(
        width: double.infinity,

        // Keep this white ALWAYS.
        color: Colors.white,

        padding: const EdgeInsets.symmetric(
          vertical: 8,
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: List.generate(
            items.length,
            (index) {
              final selected = index == currentIndex;
              final item = items[index];

              final color = selected
                  ? AppColors.primary
                  : AppColors.textMuted;

              return InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(16),

                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        selected
                            ? item.activeIcon
                            : item.icon,
                        color: color,
                        size: 24,
                      ),

                      const SizedBox(height: 3),

                      Text(
                        item.label,
                        style: AppTextStyles.navLabel.copyWith(
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}