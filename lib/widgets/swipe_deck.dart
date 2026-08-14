import 'package:flutter/material.dart';
import '../models/deal.dart';
import '../models/enums.dart';
import 'deal_card.dart';

/// Reproduces `DiscoverView`'s deck: a `Stack` of up to 3 cards, front card
/// draggable, with rotation + offset following the drag and a spring-back /
/// swipe-out animation, mirroring the SwiftUI `DragGesture` + `withAnimation`
/// logic.
class SwipeDeck extends StatefulWidget {
  const SwipeDeck({
    super.key,
    required this.deals,
    required this.currentIndex,
    required this.onSwipe,
    required this.onOpenDeal,
    this.height = 450,
  });

  final List<Deal> deals;
  final int currentIndex;
  final void Function(SwipeDirection direction, Deal deal) onSwipe;
  final void Function(Deal deal) onOpenDeal;
  final double height;

  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck> with SingleTickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  bool _isSwiping = false;
  late final AnimationController _controller;
  Animation<Offset>? _animation;

  static const double _horizontalThreshold = 110;
  static const double _verticalThreshold = 105;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    )..addListener(() {
        if (_animation != null) {
          setState(() => _dragOffset = _animation!.value);
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateTo(Offset target, {VoidCallback? onDone}) {
    _animation = Tween<Offset>(begin: _dragOffset, end: target).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward(from: 0).whenComplete(() {
      if (onDone != null) onDone();
    });
  }

  void _handleDragEnd(DragEndDetails details, Deal deal) {
    if (_isSwiping) return;
    final dx = _dragOffset.dx;
    final dy = _dragOffset.dy;

    if (dx > _horizontalThreshold) {
      _performSwipe(SwipeDirection.like, deal);
    } else if (dx < -_horizontalThreshold) {
      _performSwipe(SwipeDirection.skip, deal);
    } else if (dy < -_verticalThreshold) {
      _performSwipe(SwipeDirection.superLike, deal);
    } else {
      _animateTo(Offset.zero);
    }
  }

  void _performSwipe(SwipeDirection direction, Deal deal) {
    if (_isSwiping) return;
    _isSwiping = true;

    late final Offset exitOffset;
    switch (direction) {
      case SwipeDirection.skip:
        exitOffset = const Offset(-520, 30);
        break;
      case SwipeDirection.like:
        exitOffset = const Offset(520, 20);
        break;
      case SwipeDirection.superLike:
        exitOffset = const Offset(30, -620);
        break;
    }

    widget.onSwipe(direction, deal);

    _animateTo(exitOffset, onDone: () {
      setState(() {
        _dragOffset = Offset.zero;
        _isSwiping = false;
      });
    });
  }

  @override
  void didUpdateWidget(covariant SwipeDeck oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _dragOffset = Offset.zero;
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.deals.skip(widget.currentIndex).take(3).toList();

    return SizedBox(
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (int i = visible.length - 1; i >= 0; i--)
            _buildStackedCard(visible[i], i),
        ],
      ),
    );
  }

  Widget _buildStackedCard(Deal deal, int offset) {
    final isInteractive = offset == 0;
    final dragX = isInteractive ? _dragOffset.dx : 0.0;
    final dragY = isInteractive ? _dragOffset.dy : 0.0;
    final rotation = isInteractive ? (dragX / 22) * (3.14159 / 180) : 0.0;
    final scale = 1 - offset * 0.045;
    final translateY = offset * 12.0 + (isInteractive ? dragY * 0.15 : 0.0);

    Widget card = Transform.translate(
      offset: Offset(dragX, translateY),
      child: Transform.rotate(
        angle: rotation,
        child: Transform.scale(
          scale: scale,
          child: DealCard(
            deal: deal,
            onTap: () => widget.onOpenDeal(deal),
          ),
        ),
      ),
    );

    if (!isInteractive) {
      return IgnorePointer(child: card);
    }

    return GestureDetector(
      onPanUpdate: (details) {
        if (_isSwiping) return;
        setState(() {
          _dragOffset += details.delta;
        });
      },
      onPanEnd: (details) => _handleDragEnd(details, deal),
      child: card,
    );
  }
}
