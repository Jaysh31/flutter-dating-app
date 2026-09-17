import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/badge_chip.dart';

/// Full-screen "Compliment Ideas" page opened by tapping "Try" on the
/// compliment bottom sheet. Category chips filter canned suggestions;
/// tapping a suggestion pops back with the text.
class ComplimentIdeasScreen extends StatefulWidget {
  const ComplimentIdeasScreen({super.key});

  @override
  State<ComplimentIdeasScreen> createState() => _ComplimentIdeasScreenState();
}

class _ComplimentIdeasScreenState extends State<ComplimentIdeasScreen> {
  String _selectedCategory = 'Flirty';

  static const Map<String, List<String>> _ideas = {
    'Sweet': [
      "You seem like the kind of person who makes ordinary days feel special.",
      "Your smile is honestly the best part of my scroll today.",
      "I have a feeling talking to you will make my week better.",
    ],
    'Playful': [
      "Okay, who gave you permission to be this interesting?",
      "I'm convinced your photos are hiding at least three good stories.",
      "Betting you're way more fun than your profile lets on.",
    ],
    'Admiring': [
      "Your profile has more personality than most people I've matched with.",
      "The way you talk about your work is genuinely impressive.",
      "You clearly know exactly who you are — that's rare.",
    ],
    'Flirty': [
      "Not gonna lie, your smile stopped my scroll 😍",
      "You're trouble, I can already tell — the good kind.",
      "If you're as fun in person as your profile, I'm in.",
      "I think we'd make a dangerously good team ☕➡️🍷",
      "You've got a vibe I can't quite look away from.",
      "Coffee, you, and good conversation — when's good for you?",
    ],
    'First message': [
      "Hey! What's the story behind your favourite photo here?",
      "Okay I have to ask — best trip you've ever taken?",
      "Your profile made me smile, figured I'd say hi.",
    ],
  };

  @override
  Widget build(BuildContext context) {
    final ideas = _ideas[_selectedCategory] ?? [];
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE9D9F0), Color(0xFFD9E4F2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleIconButton(icon: Icons.arrow_back_ios_new_rounded, onTap: () => Navigator.pop(context)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: const Icon(Icons.chat_bubble_outline_rounded, size: 26),
                  ),
                  const SizedBox(height: 12),
                  const Text('Compliment Ideas', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  const Text('pick one to make a great first impression', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: _ideas.keys.map((cat) {
                  final selected = cat == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                      selectedColor: AppColors.primary,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: StadiumBorder(side: BorderSide(color: selected ? AppColors.primary : AppColors.divider)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: ideas.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final idea = ideas[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.pop(context, idea),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Text(idea, style: const TextStyle(fontSize: 14, height: 1.4)),
                    ),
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
