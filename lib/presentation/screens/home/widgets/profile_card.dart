import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/badge_chip.dart';
import '../../../../domain/entities/user_entity.dart';

/// The main profile card shown in the Home swipe stack. Tapping it opens
/// the full scrollable detail sheet; the rose FAB opens the compliment
/// bottom sheet.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.user,
    required this.onTap,
    required this.onRoseTap,
    required this.onUndo,
    required this.onMore,
  });

  final UserEntity user;
  final VoidCallback onTap;
  final VoidCallback onRoseTap;
  final VoidCallback onUndo;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
CachedNetworkImage(
  imageUrl: user.largePhotoUrl,
  fit: BoxFit.cover,
  filterQuality: FilterQuality.high,
  placeholder: (_, __) => Container(
    color: AppColors.surfaceMuted,
  ),
  errorWidget: (_, __, ___) => Container(
    color: AppColors.surfaceMuted,
    child: const Icon(
      Icons.person,
      size: 80,
      color: AppColors.textMuted,
    ),
  ),
),
            // Bottom gradient so text stays legible over any photo.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 220,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              child: CircleIconButton(icon: Icons.replay_rounded, onTap: onUndo, background: Colors.white),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: CircleIconButton(icon: Icons.more_vert_rounded, onTap: onMore, background: Colors.white),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 120,
              child: Row(
                children: [
                  BadgeChip(label: '${user.matchPercent}% Match', dotColor: AppColors.info),
                  const SizedBox(width: 6),
                  BadgeChip(label: '${user.trustPercent}% Trust', dotColor: AppColors.success),
                  const SizedBox(width: 6),
                  BadgeChip(label: '~${user.replyTimeMinutes}m Reply', dotColor: AppColors.warning),
                ],
              ),
            ),
            Positioned(
              left: 16,
              right: 70,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          color: user.isOnline ? AppColors.success : AppColors.textMuted,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                      Flexible(
                        child: Text(
                          '${user.firstName} ${user.age}',
                          style: AppTextStyles.nameAge,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.verified_rounded, color: AppColors.primary, size: 18),
                    ],
                  ),
                  // const SizedBox(height: ),
                  _InfoLine(icon: Icons.location_on, text: '${user.city} · ${user.distanceKm.toStringAsFixed(0)} km away'),
                  _InfoLine(icon: Icons.work_outline_rounded, text: '${user.profession} · ${user.heightDisplay}'),
                  _InfoLine(icon: Icons.favorite, text: user.relationshipGoal),

                ],
              ),
            ),
            Positioned(
              right: 16,
              bottom: 16,
              child: GestureDetector(
                onTap: onRoseTap,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: const Text('🌹', style: TextStyle(fontSize: 22)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 14),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
