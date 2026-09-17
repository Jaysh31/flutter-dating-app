import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  static const _items = [
    (Icons.person_outline_rounded, 'My Profile'),
    (Icons.workspace_premium_outlined, 'Go Premium'),
    (Icons.card_giftcard_outlined, 'My Gifts'),
    (Icons.wallet_outlined, 'Wallet & Coins'),
    (Icons.privacy_tip_outlined, 'Privacy Settings'),
    (Icons.help_outline_rounded, 'Help & Support'),
    (Icons.settings_outlined, 'Settings'),
    (Icons.logout_rounded, 'Log out'),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const CircleAvatar(radius: 28, backgroundColor: AppColors.primaryLight, child: Icon(Icons.person, color: Colors.white)),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('You', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                      Text('View & edit profile', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: _items.length,
                itemBuilder: (context, i) {
                  final (icon, label) = _items[i];
                  return ListTile(
                    leading: Icon(icon, color: AppColors.textPrimary),
                    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
                    onTap: () => Navigator.pop(context),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
