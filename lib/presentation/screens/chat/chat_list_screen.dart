import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/badge_chip.dart';
import '../../../domain/entities/user_entity.dart';

import '../../bloc/home/home_bloc.dart';
import '../../bloc/home/home_state.dart';

import 'chat_detail_screen.dart';

class _ChatPreview {
  const _ChatPreview({
    required this.matchPercent,
    required this.lastMessage,
    required this.time,
    this.progress = 0,
    this.progressLabel,
    this.isTyping = false,
    this.online = true,
    this.unreadCount = 0,
  });

  final int matchPercent;
  final String lastMessage;
  final String time;
  final double progress;
  final String? progressLabel;
  final bool isTyping;
  final bool online;
  final int unreadCount;
}

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  int _filter = 0;

  static const _filters = [
    'All',
    'Unread',
    'Online',
    'Nearby',
    'Date Invites',
  ];

  // UI-only chat information.
  // Profile name, age and image come from RandomUser API.
  static const _chatDetails = [
    _ChatPreview(
      matchPercent: 92,
      lastMessage: "Can't wait to see you tonight at the...",
      time: '2m',
      progress: 0.85,
      progressLabel: '🎁 Gift unlocked!',
      unreadCount: 2,
    ),
    _ChatPreview(
      matchPercent: 88,
      lastMessage: 'Typing...',
      time: 'Now',
      isTyping: true,
      progress: 0.72,
      progressLabel: '18/25 for Premium Rose 🌹',
    ),
    _ChatPreview(
      matchPercent: 75,
      lastMessage: 'That sounds like an amazing hobby! Ho...',
      time: '1h',
      progress: 0.2,
      progressLabel: '5/25 · Deadline 14h ⏰',
    ),
    _ChatPreview(
      matchPercent: 95,
      lastMessage: "You: Hey! I'm heading over now.",
      time: '3h',
      progress: 0.9,
      progressLabel: '22/25 for Silver Ring 💍',
    ),
    _ChatPreview(
      matchPercent: 81,
      lastMessage: 'Sounds good, see you then!',
      time: 'Yesterday',
      online: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is HomeError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              );
            }

            if (state is! HomeLoaded || state.profiles.isEmpty) {
              return const Center(
                child: Text('No profiles available'),
              );
            }

            // SAME 20 PROFILES LOADED FROM:
            // https://randomuser.me/api/?results=20
            final profiles = state.profiles;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // =====================================================
                // HEADER
                // =====================================================

                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    8,
                    16,
                    0,
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Messages',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),

                      CircleIconButton(
                        icon: Icons.settings_outlined,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                // =====================================================
                // SEARCH
                // =====================================================

                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    12,
                    16,
                    0,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: AppColors.textMuted,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText:
                                  'Search matches or messages',
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding:
                                  EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // =====================================================
                // NEW MATCHES
                // =====================================================

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: Row(
                    children: const [
                      Text(
                        'NEW MATCHES',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          fontSize: 12,
                          letterSpacing: 0.6,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'See all →',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 82,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    itemCount:
                        profiles.length >= 5
                            ? 5
                            : profiles.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(width: 14),
                    itemBuilder: (context, i) {
                      final user = profiles[i];

                      return _NewMatchAvatar(
                        user: user,
                      );
                    },
                  ),
                ),

                // =====================================================
                // FILTERS
                // =====================================================

                const SizedBox(height: 12),

                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    itemCount: _filters.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final selected = i == _filter;

                      return ChoiceChip(
                        label: Text(_filters[i]),
                        selected: selected,
                        onSelected: (_) {
                          setState(() {
                            _filter = i;
                          });
                        },
                        selectedColor: AppColors.primary,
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
                                ? AppColors.primary
                                : AppColors.divider,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // =====================================================
                // CHAT LIST
                // =====================================================

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      10,
                      16,
                      16,
                    ),
                    itemCount: profiles.length >=
                            _chatDetails.length
                        ? _chatDetails.length
                        : profiles.length,
                    itemBuilder: (context, i) {
                      final user = profiles[i];
                      final chat = _chatDetails[i];

                      return _ChatTile(
                        user: user,
                        chat: chat,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// =============================================================
// NEW MATCH AVATAR
// =============================================================

class _NewMatchAvatar extends StatelessWidget {
  const _NewMatchAvatar({
    required this.user,
  });

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatDetailScreen(
              name: user.firstName,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: user.largePhotoUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Icon(
                      Icons.person,
                      color: AppColors.textMuted,
                    ),
                  );
                },
                errorWidget: (
                  context,
                  url,
                  error,
                ) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Icon(
                      Icons.person,
                      color: AppColors.textMuted,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 4),

          SizedBox(
            width: 65,
            child: Text(
              user.firstName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// CHAT TILE
// =============================================================

class _ChatTile extends StatelessWidget {
  const _ChatTile({
    required this.user,
    required this.chat,
  });

  final UserEntity user;
  final _ChatPreview chat;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),

      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatDetailScreen(
              name: user.firstName,
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // =====================================================
            // REAL API PROFILE IMAGE
            // =====================================================

            Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor:
                      AppColors.surfaceMuted,

                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl:
                          user.largePhotoUrl,
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,

                      placeholder: (
                        context,
                        url,
                      ) {
                        return Container(
                          color:
                              AppColors.surfaceMuted,
                          child: const Icon(
                            Icons.person,
                            color:
                                AppColors.textMuted,
                          ),
                        );
                      },

                      errorWidget: (
                        context,
                        url,
                        error,
                      ) {
                        return Container(
                          color:
                              AppColors.surfaceMuted,
                          child: const Icon(
                            Icons.person,
                            color:
                                AppColors.textMuted,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                if (chat.online)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration:
                          BoxDecoration(
                        color:
                            AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 12),

            // =====================================================
            // CHAT CONTENT
            // =====================================================

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${user.firstName}, ${user.age}',
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration:
                            BoxDecoration(
                          color: AppColors.primary
                              .withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(
                            10,
                          ),
                        ),
                        child: Text(
                          '${chat.matchPercent}% Match',
                          style:
                              const TextStyle(
                            color:
                                AppColors.primary,
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        ),
                      ),

                      const Spacer(),

                      Text(
                        chat.time,
                        style: const TextStyle(
                          fontSize: 11,
                          color:
                              AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          maxLines: 1,
                          overflow:
                              TextOverflow.ellipsis,
                          style: TextStyle(
                            color: chat.isTyping
                                ? AppColors.primary
                                : AppColors
                                    .textSecondary,
                            fontWeight: chat.isTyping
                                ? FontWeight.w700
                                : FontWeight.w400,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      if (chat.unreadCount > 0) ...[
                        const SizedBox(width: 6),

                        CircleAvatar(
                          radius: 9,
                          backgroundColor:
                              AppColors.primary,
                          child: Text(
                            '${chat.unreadCount}',
                            style:
                                const TextStyle(
                              fontSize: 10,
                              color:
                                  Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),

                  if (chat.progressLabel != null) ...[
                    const SizedBox(height: 8),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(4),
                      child:
                          LinearProgressIndicator(
                        value: chat.progress,
                        minHeight: 5,
                        backgroundColor:
                            AppColors.divider,
                        color:
                            AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      chat.progressLabel!,
                      style: const TextStyle(
                        fontSize: 11,
                        color:
                            AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}