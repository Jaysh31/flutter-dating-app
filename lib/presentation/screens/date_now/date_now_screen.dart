import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class DateNowScreen extends StatefulWidget {
  const DateNowScreen({super.key});

  @override
  State<DateNowScreen> createState() => _DateNowScreenState();
}

class _DateNowScreenState extends State<DateNowScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> dates = [
    {
      'image': 'assets/images/hotel2.jpg',
      'location': 'Olive Bar, Mahalaxmi',
      'distance': '3.4 km away',
      'time': '8:30 PM',
      'type': 'Dinner',
      'title': 'Pasta & Honest Chats',
      'subtitle': 'Foodie looking for a dinner buddy 🍝',
      'match': '88%',
      'people': 'Just 1',
      'pay': "I'll pay",
      'name': 'Ananya',
      'age': '25',
      'details': 'she/her • Foodie',
    },
    {
      'image': 'assets/images/hotel2.jpg',
      'location': 'Sky Lounge, Pune',
      'distance': '5.2 km away',
      'time': '7:30 PM',
      'type': 'Drinks',
      'title': 'Drinks & Good Vibes',
      'subtitle': 'Looking for someone fun to hang out with 🍹',
      'match': '91%',
      'people': 'Just 1',
      'pay': "I'll pay",
      'name': 'Riya',
      'age': '24',
      'details': 'she/her • Traveller',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final date = dates[selectedTab];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F4),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildDateTabs(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Column(
                  children: [
                    _buildDateCard(date),
                    const SizedBox(height: 14),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // HEADER
  // ----------------------------------------------------------

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
      child: Row(
        children: [
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Date ',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: 'Now',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.primaryGradient,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                SizedBox(width: 6),
                Text(
                  'My Plans',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                SizedBox(width: 5),
                CircleAvatar(
                  radius: 9,
                  backgroundColor: Colors.white,
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // TODAY / TOMORROW / WEEKEND
  // ----------------------------------------------------------

  Widget _buildDateTabs() {
    final tabs = ['Today', 'Tomorrow', 'Weekend'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: List.generate(
          tabs.length,
          (index) {
            final selected = selectedTab == index;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTab = index == 0 ? 0 : 1;
                  });
                },
                child: Container(
                  margin: EdgeInsets.only(
                    right: index == tabs.length - 1 ? 0 : 8,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFFFF0F4)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: selected
                          ? AppColors.primary
                          : const Color(0xFFE8E4E2),
                      width: selected ? 1.4 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: selected
                            ? AppColors.primary
                            : const Color(0xFF555555),
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // MAIN DATE CARD
  // ----------------------------------------------------------

  Widget _buildDateCard(Map<String, dynamic> date) {
    return Container(
      height: 435,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              date['image'],
              fit: BoxFit.cover,
            ),
          ),

          // Dark gradient over image
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(.05),
                    Colors.black.withOpacity(.05),
                    Colors.black.withOpacity(.25),
                    Colors.black.withOpacity(.85),
                  ],
                  stops: const [
                    0.0,
                    .35,
                    .65,
                    1.0,
                  ],
                ),
              ),
            ),
          ),

          // LIVE location
          Positioned(
            top: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF49C987),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.circle,
                    color: Colors.white,
                    size: 7,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Live • ${date['location']}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Distance
          Positioned(
            top: 52,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.55),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: Colors.white,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    date['distance'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom content
          Positioned(
            left: 14,
            right: 14,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _smallTag(
                      Icons.calendar_today_rounded,
                      'TODAY',
                    ),
                    const SizedBox(width: 6),
                    _smallTag(
                      Icons.access_time_rounded,
                      date['time'],
                    ),
                    const SizedBox(width: 6),
                    _smallTag(
                      Icons.restaurant_rounded,
                      date['type'],
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                Text(
                  date['title'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  date['subtitle'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 9),

                Row(
                  children: [
                    _infoChip('💜 ${date['match']} match'),
                    const SizedBox(width: 5),
                    _infoChip('👥 ${date['people']}'),
                    const SizedBox(width: 5),
                    _infoChip('💛 ${date['pay']}'),
                  ],
                ),

                const SizedBox(height: 9),

                // Profile row
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(.48),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            date['image'],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${date['name']}, ${date['age']} ✓',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              date['details'],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        'Profile →',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Rose button
          Positioned(
            right: 14,
            bottom: 108,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.9),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    '🌹',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 9,
            color: const Color(0xFF555555),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF555555),
              fontSize: 8,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 8,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // BOTTOM ACTIONS
  // ----------------------------------------------------------

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.close_rounded,
              size: 17,
            ),
            label: const Text('Skip'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF777777),
              backgroundColor: Colors.white,
              side: BorderSide.none,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.calendar_month_rounded,
              size: 16,
            ),
            label: const Text('Request Date'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
              ),
            ),
          ),
        ),
      ],
    );
  }
}