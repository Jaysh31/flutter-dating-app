import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import 'gradient_button.dart';

/// Shimmer placeholder shaped like the profile card, shown while the
/// randomuser.me API call for the Home screen is in flight.
class HomeCardShimmer extends StatelessWidget {
  const HomeCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE7DED7),
      highlightColor: const Color(0xFFF5EFEA),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
      ),
    );
  }
}

/// Generic full-screen / full-section error state with retry action.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    this.title = 'Something went wrong',
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.wifi_off_rounded, color: AppColors.primary, size: 32),
            ),
            const SizedBox(height: 20),
            Text(title, style: AppTextStyles.h2, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(message, style: AppTextStyles.bodyMuted, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            GradientButton(label: 'Try again', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

/// Shown when the swipe stack has no more profiles left.
class EmptyStackView extends StatelessWidget {
  const EmptyStackView({super.key, required this.onRefresh});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite_rounded, color: AppColors.primaryLight, size: 56),
            const SizedBox(height: 16),
            const Text("You're all caught up!", style: AppTextStyles.h2, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text(
              'Check back later for new profiles near you.',
              style: AppTextStyles.bodyMuted,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            GradientButton(label: 'Refresh', onPressed: onRefresh),
          ],
        ),
      ),
    );
  }
}
