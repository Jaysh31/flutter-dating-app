import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';

class _EventItem {
  const _EventItem(this.title, this.date, this.location, this.attendees);
  final String title;
  final String date;
  final String location;
  final int attendees;
}

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  static const _events = [
    _EventItem('Singles Mixer @ Koregaon Park', 'Fri, 20 Sep · 7:00 PM', 'Blue Tokai, Pune', 42),
    _EventItem('Speed Dating Night', 'Sat, 21 Sep · 8:00 PM', 'The Yard, Pune', 30),
    _EventItem('Coffee & Conversations', 'Sun, 22 Sep · 11:00 AM', 'Third Wave Coffee', 18),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Events near you', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            const Text('Meet matches in person at curated events', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 20),
            for (final e in _events) _EventCard(event: e),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});
  final _EventItem event;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 110,
              width: double.infinity,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: AppColors.ambitionCardGradient)),
              child: const Icon(Icons.celebration_outlined, color: Colors.white, size: 36),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 6),
                Row(children: [
                  const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                  Text(event.date, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ]),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on_outlined, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                  Text(event.location, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ]),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('${event.attendees} going', style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                    const Spacer(),
                    SizedBox(width: 120, child: GradientButton(label: 'RSVP', onPressed: () {}, height: 38)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
