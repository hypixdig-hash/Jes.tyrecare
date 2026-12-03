import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

/// Renders MAYINARC's architectural "Scrap Tyre Leaf Tree" elevation (A-101):
/// a crisp 25-ft (7.62 m × 3.6 m base) conical silhouette filled with a
/// continuous interlocking staggered tyre-leaf lattice.
class TyreTreeGraphic extends StatelessWidget {
  final double width;
  final double height;
  final Color tyreStrokeColor;
  final Color topperColor;

  const TyreTreeGraphic({
    super.key,
    this.width = 240,
    this.height = 340,
    this.tyreStrokeColor = AppColors.primary,
    this.topperColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _ScrapTyreLeafTreePainter(
          strokeColor: tyreStrokeColor,
          accentColor: topperColor,
        ),
      ),
    );
  }
}

class _ScrapTyreLeafTreePainter extends CustomPainter {
  final Color strokeColor;
  final Color accentColor;

  _ScrapTyreLeafTreePainter({
    required this.strokeColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // A-101 proportion: 7.62 m height × 3.6 m base diameter (~1 : 2.12)
    const double topPad = 14;
    const double bottomPad = 10;
    final double treeHeight = size.height - topPad - bottomPad;
    final double baseWidth = (treeHeight / 2.05).clamp(0.0, size.width - 16);
    final double centerX = size.width / 2;
    final double topY = topPad;
    final double bottomY = topY + treeHeight;
    final double leftX = centerX - baseWidth / 2;
    final double rightX = centerX + baseWidth / 2;

    final conePath = Path()
      ..moveTo(centerX, topY)
      ..lineTo(rightX, bottomY)
      ..lineTo(leftX, bottomY)
      ..close();

    // Subtle background tint inside the cone
    canvas.drawPath(
      conePath,
      Paint()
        ..color = strokeColor.withValues(alpha: 0.03)
        ..style = PaintingStyle.fill,
    );

    // Clip the interlocking leaf-lattice cleanly to the cone silhouette
    canvas.save();
    canvas.clipPath(conePath);

    const int cols = 12;
    const int rows = 20;
    final double cellW = baseWidth / cols;
    final double rowStepY = treeHeight / rows;
    // Tall pointed hexagonal leaf proportions (matching A-101)
    final double leafH = rowStepY * 1.34;
    final double halfW = cellW * 0.5;
    final double halfH = leafH * 0.5;
    final double shoulderH = leafH * 0.24;

    final latticePaint = Paint()
      ..color = strokeColor.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeJoin = StrokeJoin.round;

    for (int row = 0; row <= rows + 1; row++) {
      final double cy = bottomY - row * rowStepY;
      final double xOffset = row.isOdd ? halfW : 0.0;

      for (int col = -1; col <= cols + 1; col++) {
        final double cx = leftX + col * cellW + xOffset;
        final leaf = Path()
          ..moveTo(cx, cy - halfH)
          ..lineTo(cx + halfW, cy - shoulderH)
          ..lineTo(cx + halfW, cy + shoulderH)
          ..lineTo(cx, cy + halfH)
          ..lineTo(cx - halfW, cy + shoulderH)
          ..lineTo(cx - halfW, cy - shoulderH)
          ..close();

        canvas.drawPath(leaf, latticePaint);
      }
    }

    canvas.restore();

    // Crisp outer architectural cone outline
    canvas.drawPath(
      conePath,
      Paint()
        ..color = strokeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.miter,
    );

    // Subtle warm-gold apex star/diamond accent
    final apexDiamond = Path()
      ..moveTo(centerX, topY - 7)
      ..lineTo(centerX + 5, topY)
      ..lineTo(centerX, topY + 7)
      ..lineTo(centerX - 5, topY)
      ..close();
    canvas.drawPath(
      apexDiamond,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _ScrapTyreLeafTreePainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor;
  }
}
