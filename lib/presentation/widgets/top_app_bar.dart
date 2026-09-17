import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/badge_chip.dart';

class HomeTopBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeTopBar({
    super.key,
    required this.onMenuTap,
    required this.onNotificationsTap,
  });

  final VoidCallback onMenuTap;
  final VoidCallback onNotificationsTap;

  // 56 for the actual toolbar + status bar height
  @override
  Size get preferredSize => const Size.fromHeight(88);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
          ),
          child: Row(
            children: [
              CircleIconButton(
                icon: Icons.menu_rounded,
                onTap: onMenuTap,
              ),

              const Spacer(),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Daily 25',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              CircleIconButton(
                icon: Icons.bolt_rounded,
                onTap: () {},
              ),

              const SizedBox(width: 8),

              CircleIconButton(
                icon: Icons.tune_rounded,
                onTap: () {},
              ),

              const SizedBox(width: 8),

              CircleIconButton(
                icon: Icons.notifications_none_rounded,
                onTap: onNotificationsTap,
                showDot: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}