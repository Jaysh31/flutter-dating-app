import 'package:flutter/material.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../admirers/admirers_screen.dart';
import '../chat/chat_list_screen.dart';
import '../date_now/date_now_screen.dart';
import '../events/events_screen.dart';
import '../home/home_screen.dart';

/// Hosts the bottom navigation bar and keeps each tab's state alive
/// via IndexedStack, matching the always-present nav bar seen
/// throughout the recording.
class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    DateNowScreen(),
    AdmirersScreen(),
    ChatListScreen(),
    EventsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
