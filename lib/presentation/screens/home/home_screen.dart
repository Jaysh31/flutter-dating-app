import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/badge_chip.dart';
import '../../../core/widgets/state_widgets.dart';
import '../../../domain/entities/user_entity.dart';

import '../../bloc/home/home_bloc.dart';
import '../../bloc/home/home_event.dart';
import '../../bloc/home/home_state.dart';
import '../../widgets/top_app_bar.dart';

import '../menu/app_drawer.dart';
import '../notifications/notifications_screen.dart';

import 'widgets/compliment_bottom_sheet.dart';
import 'widgets/swipeable_card_stack.dart';
import '../../widgets/profile_video_section.dart';
import '../chat/chat_detail_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
bool _isScrolled = false;
  @override
  void initState() {
    super.initState();

    context.read<HomeBloc>().add(
          const HomeFetchProfilesRequested(),
        );
  }

  // ============================================================
  // COMPLIMENT (ROSE)
  // ============================================================

  void _openCompliment(UserEntity user) {
    ComplimentBottomSheet.show(
      context,
      user,
      (message) => _onSent(user, message),
    );
  }

  void _onSent(UserEntity user, String message) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChatDetailScreen(
          name: user.firstName,
          initialMessage: message,
        ),
      ),
    );
  }

  // ============================================================
  // MORE OPTIONS
  // ============================================================

  void _showMoreOptions(UserEntity user) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Report'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.block_rounded),
                title: const Text('Block'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.share_outlined),
                title: const Text('Share profile'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
backgroundColor: _isScrolled
    ? const Color(0xFFF3E9DD)
    : Colors.white,
          drawer: const AppDrawer(),

      appBar: HomeTopBar(
        onMenuTap: () {
          _scaffoldKey.currentState?.openDrawer();
        },
        onNotificationsTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const NotificationsScreen(),
            ),
          );
        },
      ),

      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: HomeCardShimmer(),
            );
          }

          if (state is HomeError) {
            return AppErrorView(
              message: state.message,
              onRetry: () {
                context.read<HomeBloc>().add(
                      const HomeFetchProfilesRequested(),
                    );
              },
            );
          }

          final loaded = state as HomeLoaded;

          if (loaded.profiles.isEmpty) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () async {
                context.read<HomeBloc>().add(
                      const HomeRefreshRequested(),
                    );
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: EmptyStackView(
                      onRefresh: () {
                        context.read<HomeBloc>().add(
                              const HomeRefreshRequested(),
                            );
                      },
                    ),
                  ),
                ],
              ),
            );
          }

          final currentUser = loaded.profiles.last;
return RefreshIndicator(
  color: AppColors.primary,

  onRefresh: () async {
    context.read<HomeBloc>().add(
          const HomeRefreshRequested(),
        );

    await context.read<HomeBloc>().stream.firstWhere(
          (s) => s is HomeLoaded && !s.isRefreshing,
        );
  },

  child: NotificationListener<ScrollNotification>(
    onNotification: (notification) {
      if (notification.metrics.pixels > 20 && !_isScrolled) {
        setState(() {
          _isScrolled = true;
        });
      } else if (notification.metrics.pixels <= 20 && _isScrolled) {
        setState(() {
          _isScrolled = false;
        });
      }

      return false;
    },

    child: CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),

      slivers: [

        // ============================================================
        // PROFILE CARD
        // ============================================================

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              8,
              16,
              16, // IMPORTANT: bottom gap
            ),

            child: SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.73,

              child: SwipeableCardStack(
                profiles: loaded.profiles,

                onSwiped: (user, liked) {
                  context.read<HomeBloc>().add(
                        HomeProfileSwiped(
                          user.id,
                          liked,
                        ),
                      );
                },

                onTapCard: (_) {},

                onRoseTap: _openCompliment,

                onUndo: () {
                  context.read<HomeBloc>().add(
                        const HomeUndoRequested(),
                      );
                },

                onMore: _showMoreOptions,
              ),
            ),
          ),
        ),

// ============================================================
// MATCH / TRUST / REPLY BADGES
// ============================================================

SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.fromLTRB(
      16,
      4,
      16,
      0,
    ),
    child: _ProfileBadges(
      user: currentUser,
    ),
  ),
),
        // ============================================================
        // ABOUT
        // ============================================================

        SliverToBoxAdapter(
          child: _AboutSection(
            user: currentUser,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // BASICS
        // ============================================================

        SliverToBoxAdapter(
          child: _BasicsSection(
            user: currentUser,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // PROFILE VIDEO
        // ============================================================

        const SliverToBoxAdapter(
          child: ProfileVideoSection(),
        ),

        // ============================================================
        // WIN ME OVER
        // ============================================================

        SliverToBoxAdapter(
          child: _WinMeOverSection(
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // CAREER & AMBITION
        // ============================================================

        SliverToBoxAdapter(
          child: _CareerSection(
            user: currentUser,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // PHOTO
        // ============================================================

        SliverToBoxAdapter(
          child: _PhotoSection(
            url: currentUser.largePhotoUrl,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // SIMPLE PLEASURES
        // ============================================================

        SliverToBoxAdapter(
          child: _SimplePleasuresSection(
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // INTERESTS
        // ============================================================

        SliverToBoxAdapter(
          child: _InterestsSection(
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // LIFESTYLE
        // ============================================================

        SliverToBoxAdapter(
          child: _LifestyleSection(
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // DATING GOAL
        // ============================================================

        SliverToBoxAdapter(
          child: _DatingGoalSection(
            user: currentUser,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // LAST PHOTO
        // ============================================================

        SliverToBoxAdapter(
          child: _PhotoSection(
            url: currentUser.largePhotoUrl,
            onRoseTap: () {
              _openCompliment(currentUser);
            },
          ),
        ),

        // ============================================================
        // BOTTOM SPACE
        // ============================================================

        const SliverToBoxAdapter(
          child: SizedBox(height: 120),
        ),
      ],
    ),
  ),
);
        },
      ),
    );
  }
}

// ============================================================================
// ROSE ICON BUTTON — transparent with circular ring
// ============================================================================

// ============================================================================
// ROSE ICON BUTTON — skin/cream bg + circular ring
// ============================================================================

class _RoseIconButton extends StatelessWidget {
  const _RoseIconButton({
    this.onTap,
    this.size = 34,
    this.ringColor,
    this.backgroundColor,
  });

  final VoidCallback? onTap;
  final double size;

  /// Optional ring color. Defaults to a subtle dark ring that works
  /// on light backgrounds.
  final Color? ringColor;

  /// Optional fill color. Defaults to the app's soft cream/skin tone
  /// which blends with the app background.
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final ring = ringColor ?? Colors.black.withOpacity(0.18);

    // Skin / cream tone — matches the app's background theme.
    // If your app has a dedicated token like AppColors.surfaceMuted or
    // AppColors.background, swap it in here.
    final fill = backgroundColor ?? const Color(0xFFF3E9DD);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: fill,            // ← skin/cream fill
            shape: BoxShape.circle,
            border: Border.all(
              color: ring,
              width: 1.2,
            ),
          ),
          child: Center(
            child: Text(
              '🌹',
              style: TextStyle(fontSize: size * 0.5),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION HEADER WITH ROSE (REUSABLE)
// ============================================================================

class _SectionHeaderWithRose extends StatelessWidget {
  const _SectionHeaderWithRose({
    required this.title,
    this.onRoseTap,
  });

  final String title;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionLabel,
        ),
        _RoseIconButton(onTap: onRoseTap),
      ],
    );
  }
}

// ============================================================================
// PROFILE BADGES
// ============================================================================

class _ProfileBadges extends StatelessWidget {
  const _ProfileBadges({required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BadgeChip(
          label: '${user.matchPercent}% Match',
          dotColor: AppColors.info,
          background: AppColors.surfaceMuted,
          textColor: AppColors.textPrimary,
        ),
        const SizedBox(width: 6),
        BadgeChip(
          label: '${user.trustPercent}% Trust',
          dotColor: AppColors.success,
          background: AppColors.surfaceMuted,
          textColor: AppColors.textPrimary,
        ),
        const SizedBox(width: 6),
        BadgeChip(
          label: '~${user.replyTimeMinutes}m Replies',
          dotColor: AppColors.warning,
          background: AppColors.surfaceMuted,
          textColor: AppColors.textPrimary,
        ),
      ],
    );
  }
}

// ============================================================================
// ABOUT
// ============================================================================

class _AboutSection extends StatelessWidget {
  const _AboutSection({
    required this.user,
    this.onRoseTap,
  });

  final UserEntity user;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeaderWithRose(
            title: 'ABOUT',
            onRoseTap: onRoseTap,
          ),
          const SizedBox(height: 8),
          Text(
            user.aboutMe,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// THE BASICS
// ============================================================================

class _BasicsSection extends StatelessWidget {
  const _BasicsSection({
    required this.user,
    this.onRoseTap,
  });

  final UserEntity user;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeaderWithRose(
            title: 'THE BASICS',
            onRoseTap: onRoseTap,
          ),
          const SizedBox(height: 10),
          _InfoCard(
            rows: [
              _InfoRow(
                icon: Icons.cake_outlined,
                label: 'Age',
                value: '${user.age} years old',
                sub: _formatDob(user.dateOfBirth),
              ),
              _InfoRow(
                icon: Icons.straighten_rounded,
                label: 'Height',
                value: '${user.heightDisplay} (${user.heightCm} cm)',
              ),
              _InfoRow(
                icon: Icons.person_pin_circle_outlined,
                label: 'Lives in',
                value: user.city,
                sub: user.state,
              ),
              const _InfoRow(
                icon: Icons.favorite_border_rounded,
                label: 'Love language',
                value: 'Compliment',
                sub: 'Words of affirmation',
              ),
              const _InfoRow(
                icon: Icons.church_outlined,
                label: 'Religion',
                value: 'Not specified',
              ),
              _InfoRow(
                icon: Icons.explore_outlined,
                label: 'Interested in',
                value:
                    '${user.gender == 'male' ? 'Women' : 'Men'} · Dating',
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _formatDob(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

// ============================================================================
// THE WAY TO WIN ME OVER
// ============================================================================

class _WinMeOverSection extends StatelessWidget {
  const _WinMeOverSection({this.onRoseTap});

  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Flexible(
                  child: Text(
                    'The way to win me over is...',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                _RoseIconButton(onTap: onRoseTap),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Be genuine, make me laugh, and communicate openly.',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// INTERESTS
// ============================================================================

class _InterestsSection extends StatelessWidget {
  const _InterestsSection({this.onRoseTap});

  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    final interests = [
      ('✈', 'Travel'),
      ('☕', 'Coffee'),
      ('△', 'Trekking'),
      ('▣', 'Books'),
      ('♟', 'Yoga'),
      ('♫', 'Indie music'),
      ('♡', 'Cooking'),
      ('▣', 'Photography'),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeaderWithRose(
            title: 'INTERESTS & HOBBIES',
            onRoseTap: onRoseTap,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: interests.map((item) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.$1,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.$2,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LIFESTYLE
// ============================================================================

class _LifestyleSection extends StatelessWidget {
  const _LifestyleSection({this.onRoseTap});

  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeaderWithRose(
            title: 'LIFESTYLE',
            onRoseTap: onRoseTap,
          ),
          const SizedBox(height: 10),
          _InfoCard(
            rows: const [
              _InfoRow(
                icon: Icons.restaurant_outlined,
                label: 'Diet',
                value: 'Vegetarian',
              ),
              _InfoRow(
                icon: Icons.local_bar_outlined,
                label: 'Drinking',
                value: 'Socially',
              ),
              _InfoRow(
                icon: Icons.smoking_rooms_outlined,
                label: 'Smoking',
                value: 'Non-smoker',
              ),
              _InfoRow(
                icon: Icons.fitness_center_outlined,
                label: 'Fitness',
                value: 'Gym 4x/week',
                sub: 'Yoga · Trekking',
              ),
              _InfoRow(
                icon: Icons.flight_takeoff_outlined,
                label: 'Travel',
                value: '4–5 trips/year',
              ),
              _InfoRow(
                icon: Icons.pets_outlined,
                label: 'Pets',
                value: 'Cat parent',
              ),
              _InfoRow(
                icon: Icons.nightlight_round,
                label: 'Sleep',
                value: 'Night Owl',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// CAREER & AMBITION
// ============================================================================

class _CareerSection extends StatelessWidget {
  const _CareerSection({
    required this.user,
    this.onRoseTap,
  });

  final UserEntity user;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeaderWithRose(
            title: 'CAREER & AMBITION',
            onRoseTap: onRoseTap,
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const _InfoRow(
                  icon: Icons.school_outlined,
                  label: 'Education',
                  value: 'NIFT Pune',
                  sub: 'B.Des Fashion Design · 3rd year',
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                _InfoRow(
                  icon: Icons.work_outline_rounded,
                  label: 'Work as',
                  value: user.profession,
                  sub: 'Freelance · 2 yrs exp',
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                const _InfoRow(
                  icon: Icons.auto_awesome_outlined,
                  label: 'Work style',
                  value: 'Creative · Hybrid',
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                const _InfoRow(
                  icon: Icons.trending_up_rounded,
                  label: 'Ambition level',
                  value: 'HIGHLY DRIVEN',
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'HER BIG DREAM',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Launch her own sustainable Indian fashion label '
                        '— handcrafted, slow fashion made with heart. '
                        'Also wants to travel every fashion capital before 30.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PHOTO
// ============================================================================

class _PhotoSection extends StatelessWidget {
  const _PhotoSection({
    required this.url,
    this.onRoseTap,
  });

  final String url;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 4 / 3.2,
              child: CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                },
                errorWidget: (context, url, error) {
                  return Container(
                    color: AppColors.surfaceMuted,
                    child: const Center(
                      child: Icon(Icons.broken_image_outlined),
                    ),
                  );
                },
              ),
            ),
          ),

          // Rose button overlay — white ring so it stays visible on photo
          if (onRoseTap != null)
            Positioned(
              right: 12,
              bottom: 12,
              child: _RoseIconButton(
                onTap: onRoseTap,
                size: 40,
                ringColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// MY SIMPLE PLEASURES
// ============================================================================

class _SimplePleasuresSection extends StatelessWidget {
  const _SimplePleasuresSection({this.onRoseTap});

  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeaderWithRose(
              title: 'MY SIMPLE PLEASURES',
              onRoseTap: onRoseTap,
            ),
            const SizedBox(height: 8),
            const Text(
              'Roadside chai after a long trek, no signal, good company.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// DATING GOAL
// ============================================================================

class _DatingGoalSection extends StatelessWidget {
  const _DatingGoalSection({
    required this.user,
    this.onRoseTap,
  });

  final UserEntity user;
  final VoidCallback? onRoseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.ambitionCardGradient,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DATING GOAL',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(right: 44),
                  child: Text(
                    user.relationshipGoal,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Padding(
                  padding: EdgeInsets.only(right: 44),
                  child: Text(
                    'No pressure, no timelines — '
                    'just looking for the right person '
                    'to build something real with.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Rose button overlay — white ring so it pops on the gradient
          if (onRoseTap != null)
            Positioned(
              right: 12,
              bottom: 12,
              child: _RoseIconButton(
                onTap: onRoseTap,
                size: 40,
                ringColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// INFO CARD
// ============================================================================

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.rows});

  final List<_InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i != rows.length - 1)
              const Divider(height: 1, indent: 16, endIndent: 16),
          ],
        ],
      ),
    );
  }
}

// ============================================================================
// INFO ROW
// ============================================================================

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.sub,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? sub;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.label,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: AppTextStyles.valueBold,
                textAlign: TextAlign.right,
              ),
              if (sub != null)
                Text(
                  sub!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                  textAlign: TextAlign.right,
                ),
            ],
          ),
        ],
      ),
    );
  }
}