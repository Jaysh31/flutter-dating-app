import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../domain/entities/user_entity.dart';
import 'profile_card.dart';

/// Renders up to 3 stacked profile cards and handles the Tinder-style
/// drag-to-swipe gesture, including the rotating fling-away animation
/// and the green "LIKE" / red "NOPE" stamp that fades in while dragging.
class SwipeableCardStack extends StatefulWidget {
  const SwipeableCardStack({
    super.key,
    required this.profiles,
    required this.onSwiped,
    required this.onTapCard,
    required this.onRoseTap,
    required this.onUndo,
    required this.onMore,
  });

  final List<UserEntity> profiles; // last item = top of stack
  final void Function(UserEntity user, bool liked) onSwiped;
  final void Function(UserEntity user) onTapCard;
  final void Function(UserEntity user) onRoseTap;
  final VoidCallback onUndo;
  final void Function(UserEntity user) onMore;

  @override
  State<SwipeableCardStack> createState() => _SwipeableCardStackState();
}

class _SwipeableCardStackState extends State<SwipeableCardStack>
    with SingleTickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  double _angle = 0;
  late final AnimationController _returnController;

  @override
  void initState() {
    super.initState();
    _returnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(() {
        setState(() {
          _dragOffset = Offset.lerp(_dragOffset, Offset.zero, _returnController.value)!;
          _angle = _angle * (1 - _returnController.value);
        });
      });
  }

  @override
  void dispose() {
    _returnController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset += details.delta;
      _angle = (_dragOffset.dx / 300) * 0.4;
    });
  }

  void _onPanEnd(DragEndDetails details, UserEntity top) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (_dragOffset.dx.abs() > screenWidth * 0.3) {
      final liked = _dragOffset.dx > 0;
      _flingAway(liked, top);
    } else {
      _returnController.forward(from: 0);
    }
  }

  void _flingAway(bool liked, UserEntity top) {
    setState(() {
      _dragOffset = Offset(liked ? 800 : -800, _dragOffset.dy);
    });
    Future.delayed(const Duration(milliseconds: 180), () {
      if (!mounted) return;
      widget.onSwiped(top, liked);
      setState(() {
        _dragOffset = Offset.zero;
        _angle = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.profiles.isEmpty) return const SizedBox.shrink();

    final stackToShow = widget.profiles.length > 3
        ? widget.profiles.sublist(widget.profiles.length - 3)
        : widget.profiles;

    return Stack(
      alignment: Alignment.center,
      children: [
        for (int i = 0; i < stackToShow.length; i++)
          _buildCard(stackToShow, i),
      ],
    );
  }

  Widget _buildCard(List<UserEntity> stackToShow, int i) {
    final isTop = i == stackToShow.length - 1;
    final user = stackToShow[i];
    final depthFromTop = stackToShow.length - 1 - i;

    final scale = 1 - (depthFromTop * 0.04);
    final verticalOffset = depthFromTop * 10.0;

    Widget card = ProfileCard(
      user: user,
      onTap: () => widget.onTapCard(user),
      onRoseTap: () => widget.onRoseTap(user),
      onUndo: widget.onUndo,
      onMore: () => widget.onMore(user),
    );

    if (!isTop) {
      return Transform.translate(
        offset: Offset(0, verticalOffset),
        child: Transform.scale(scale: scale, child: card),
      );
    }

    final likeOpacity = (_dragOffset.dx / 100).clamp(0.0, 1.0);
    final nopeOpacity = (-_dragOffset.dx / 100).clamp(0.0, 1.0);

    return GestureDetector(
      onPanUpdate: _onPanUpdate,
      onPanEnd: (details) => _onPanEnd(details, user),
      child: Transform.translate(
        offset: _dragOffset,
        child: Transform.rotate(
          angle: _angle,
          child: Stack(
            children: [
              card,
              Positioned(
                top: 40,
                left: 24,
                child: Opacity(
                  opacity: likeOpacity,
                  child: Transform.rotate(angle: -pi / 12, child: const _StampLabel(text: 'LIKE', color: AppColors.success)),
                ),
              ),
              Positioned(
                top: 40,
                right: 24,
                child: Opacity(
                  opacity: nopeOpacity,
                  child: Transform.rotate(angle: pi / 12, child: const _StampLabel(text: 'NOPE', color: Colors.redAccent)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StampLabel extends StatelessWidget {
  const _StampLabel({required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 26, letterSpacing: 2),
      ),
    );
  }
}
