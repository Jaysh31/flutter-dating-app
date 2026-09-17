import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../domain/entities/user_entity.dart';
import '../compliment_ideas_screen.dart';

/// Bottom sheet shown when tapping the rose FAB on a profile card.
/// Matches the recording: title, stats row, text field with "Try",
/// Rose/Select Gift chips, Like button + Send Compliment CTA.
class ComplimentBottomSheet extends StatefulWidget {
const ComplimentBottomSheet({
  super.key,
  required this.user,
  required this.onSent,
});
  final UserEntity user;
final void Function(String message) onSent;
static Future<void> show(
  BuildContext context,
  UserEntity user,
  void Function(String message) onSent,
) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => ComplimentBottomSheet(
      user: user,
      onSent: onSent,
    ),
  );
}

  @override
  State<ComplimentBottomSheet> createState() => _ComplimentBottomSheetState();
}

class _ComplimentBottomSheetState extends State<ComplimentBottomSheet> {
  final _controller = TextEditingController();
  bool _liked = false;
  bool _giftSelected = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openIdeas() async {
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const ComplimentIdeasScreen()),
    );
    if (picked != null) {
      setState(() {
        _controller.text = picked;
        _controller.selection = TextSelection.collapsed(offset: picked.length);
      });
    }
  }

  bool get _hasContent => _controller.text.trim().isNotEmpty || _giftSelected;

void _send() {
  final message = _controller.text.trim();

  if (message.isEmpty && !_giftSelected) {
    return;
  }

  Navigator.pop(context);

  widget.onSent(
    message.isEmpty
        ? '🌹 Sent you a rose!'
        : message,
  );
}
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(4)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('COMPLIMENTING', style: AppTextStyles.sectionLabel),
            const SizedBox(height: 4),
            const Text('Prompt', style: AppTextStyles.h2),
            const SizedBox(height: 14),
            Row(
              children: const [
                _StatPill(icon: Icons.mode_comment_outlined, label: '3 comments'),
                SizedBox(width: 10),
                _StatPill(icon: Icons.local_florist_rounded, label: '2 roses', color: AppColors.primary),
                SizedBox(width: 10),
                _StatPill(icon: Icons.monetization_on_outlined, label: '5,258 balance', color: AppColors.warning),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      maxLength: 140,
                      minLines: 1,
                      maxLines: 3,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Write a sweet compliment...',
                        border: InputBorder.none,
                        counterText: '',
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _openIdeas,
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.emoji_objects_outlined, size: 16, color: AppColors.primary),
                        SizedBox(width: 4),
                        Text('Try', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text('${_controller.text.length}/140', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SelectableChip(
                    icon: '🌹',
                    label: 'Rose',
                    selected: true,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SelectableChip(
                    icon: '🎁',
                    label: 'Select Gift',
                    selected: _giftSelected,
                    onTap: () => setState(() => _giftSelected = !_giftSelected),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                InkWell(
                  onTap: () => setState(() => _liked = !_liked),
                  borderRadius: BorderRadius.circular(28),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: AppColors.primary),
                      color: _liked ? AppColors.primary.withOpacity(0.08) : Colors.transparent,
                    ),
                    child: Icon(
                      _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GradientButton(
                    label: _hasContent ? 'Send' : 'Send Compliment',
                    icon: _hasContent ? const Text('🌹', style: TextStyle(fontSize: 14)) : null,
                    enabled: _hasContent,
                    onPressed: _send,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.label, this.color = AppColors.textSecondary});
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _SelectableChip extends StatelessWidget {
  const _SelectableChip({required this.icon, required this.label, required this.selected, required this.onTap});
  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: selected ? AppColors.primary : AppColors.divider),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            if (selected) ...[
              const SizedBox(width: 6),
              const Icon(Icons.check_circle_rounded, size: 14, color: AppColors.primary),
            ],
          ],
        ),
      ),
    );
  }
}
