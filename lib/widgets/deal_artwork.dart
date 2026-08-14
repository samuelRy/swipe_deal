import 'package:flutter/material.dart';
import '../models/deal.dart';
import 'common.dart';

class DealArtworkView extends StatelessWidget {
  const DealArtworkView(
      {super.key,
      required this.deal,
      required this.reduced,
      this.borderRadius = 28});
  final Deal deal;
  final double borderRadius;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: deal.artStyle.colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Positioned(
            right: -30,
            top: -100,
            child: _decorativeCircle(240, Colors.white.withValues(alpha: 0.14)),
          ),
          Positioned(
            left: -65,
            bottom: -45,
            child: _decorativeCircle(190, Colors.black.withValues(alpha: 0.08)),
          ),
          Positioned(
            right: 10,
            bottom: 20,
            child: Transform.rotate(
              angle: -0.31,
              child: Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(36),
                ),
              ),
            ),
          ),
          if (!reduced)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        deal.category.label.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          color: Colors.white.withValues(alpha: 0.82),
                        ),
                      ),
                      const Spacer(),
                      if (deal.isVerified) const VerifiedBadge(compact: true),
                    ],
                  ),
                  const Spacer(),
                  Icon(deal.artStyle.icon,
                      size: 60, color: Colors.white.withValues(alpha: 0.96)),
                  const SizedBox(height: 8),
                  Text(
                    deal.sector,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Colors.white.withValues(alpha: 0.88),
                    ),
                  ),
                ],
              ),
            ),
          if (!reduced)
            Positioned(
              right: 16,
              bottom: 16,
              child: Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 11),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.visibility, size: 12, color: Colors.white),
                    const SizedBox(width: 6),
                    Text(
                      '${deal.viewers} watching',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (reduced) Center(child: Icon(deal.artStyle.icon, size: 40, color: Colors.white.withValues(alpha: 0.76)))
        ],
      ),
    );
  }

  Widget _decorativeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
