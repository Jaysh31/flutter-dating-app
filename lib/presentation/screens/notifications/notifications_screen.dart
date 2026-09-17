import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/badge_chip.dart';
import '../../../core/widgets/gradient_button.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    this.age,
    required this.message,
    required this.time,
    required this.imageUrl,
    this.ctaLabel,
    this.unread = false,
  });

  final String name;
  final int? age;
  final String message;
  final String time;
  final String imageUrl;
  final String? ctaLabel;
  final bool unread;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _tab = 0;

  static const _tabs = [
    'All',
    'Likes & roses',
    'Matches',
    'Gifts',
    'Dates',
  ];

  // ============================================================
  // Fake API data — replace with real API call later
  // ============================================================
  static const _items = [
    _NotificationItem(
      name: 'Dev',
      age: 27,
      message:
          '"Your trekking photos sold me — let\'s swap trail stories."',
      time: '12 min ago',
      imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      ctaLabel: 'View profile',
      unread: true,
    ),
    _NotificationItem(
      name: 'Arjun',
      age: 28,
      message:
          '"Equally driven and equally curious — that line got me."',
      time: '3h ago',
      imageUrl: 'https://randomuser.me/api/portraits/men/45.jpg',
    ),
    _NotificationItem(
      name: 'Aanya',
      age: 25,
      message:
          'You both liked each other. Say hello before the spark fades.',
      time: '40 min ago',
      imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      ctaLabel: 'Send a message',
      unread: true,
    ),
    _NotificationItem(
      name: 'Elena',
      age: 23,
      message:
          '"Haha okay that cafe pick was elite. When are you free?"',
      time: '1h ago',
      imageUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
      unread: true,
    ),
    _NotificationItem(
      name: 'Kabir',
      age: null,
      message:
          'Coffee at Blue Tokai · Today, 7:00 PM · Koregaon Park',
      time: '2h ago',
      imageUrl: 'https://randomuser.me/api/portraits/men/76.jpg',
      ctaLabel: 'Open chat',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  CircleIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notifications',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '9 new updates',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Mark all read',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Tabs
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _tabs.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final selected = i == _tab;

                  return ChoiceChip(
                    label: Text(
                      i == 0 ? '${_tabs[i]} 56' : _tabs[i],
                    ),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        _tab = i;
                      });
                    },
                    selectedColor: AppColors.textPrimary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected
                          ? Colors.white
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: selected
                            ? AppColors.textPrimary
                            : AppColors.divider,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Notifications list
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  24,
                ),
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'TODAY',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  for (final item in _items)
                    _NotificationCard(item: item),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
  });

  final _NotificationItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ------------------------------------------------
          // Profile photo from API
          // ------------------------------------------------
          ClipOval(
            child: SizedBox(
              width: 44,
              height: 44,
              child: CachedNetworkImage(
                imageUrl: item.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Center(
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  );
                },
                errorWidget: (context, url, error) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Icon(
                      Icons.person,
                      color: AppColors.textMuted,
                      size: 22,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + age + unread indicator
                Row(
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: item.age != null
                                  ? '${item.name}, ${item.age}'
                                  : item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    if (item.unread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 4),

                // Message
                Text(
                  item.message,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 6),

                // Time
                Text(
                  item.time,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),

                // CTA button
                if (item.ctaLabel != null) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 36,
                    child: GradientButton(
                      label: item.ctaLabel!,
                      onPressed: () {},
                      height: 36,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}