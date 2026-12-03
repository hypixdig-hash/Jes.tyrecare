import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

/// Renders MAYINARC's architectural "Scrap Tyre Leaf Tree" elevation (A-101):
/// a crisp 25-ft (7.62 m × 3.6 m base) conical silhouette filled with a
/// continuous interlocking staggered tyre-leaf lattice, animated from base to apex.
class TyreTreeGraphic extends StatefulWidget {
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
  State<TyreTreeGraphic> createState() => _TyreTreeGraphicState();
}

class _TyreTreeGraphicState extends State<TyreTreeGraphic>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, _) => CustomPaint(
          painter: _ScrapTyreLeafTreePainter(
            strokeColor: widget.tyreStrokeColor,
            accentColor: widget.topperColor,
            progress: _progress.value,
          ),
        ),
      ),
    );
  }
}

class _ScrapTyreLeafTreePainter extends CustomPainter {
  final Color strokeColor;
  final Color accentColor;
  final double progress;

  _ScrapTyreLeafTreePainter({
    required this.strokeColor,
    required this.accentColor,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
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
        ..color = strokeColor.withValues(alpha: 0.03 * progress)
        ..style = PaintingStyle.fill,
    );

    // Clip the interlocking leaf-lattice cleanly to the cone silhouette
    canvas.save();
    canvas.clipPath(conePath);

    const int cols = 12;
    const int rows = 20;
    final double cellW = baseWidth / cols;
    final double rowStepY = treeHeight / rows;
    final double leafH = rowStepY * 1.34;
    final double halfW = cellW * 0.5;
    final double halfH = leafH * 0.5;
    final double shoulderH = leafH * 0.24;

    final double visibleRows = progress * (rows + 1);

    for (int row = 0; row <= rows + 1; row++) {
      if (row > visibleRows) break;
      final double rowAlpha = (visibleRows - row).clamp(0.0, 1.0);
      final double cy = bottomY - row * rowStepY;
      final double xOffset = row.isOdd ? halfW : 0.0;

      final latticePaint = Paint()
        ..color = strokeColor.withValues(alpha: 0.85 * rowAlpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..strokeJoin = StrokeJoin.round;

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
        ..color = strokeColor.withValues(alpha: progress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.miter,
    );

    // Warm-gold apex star/diamond accent reveals at the peak
    final double apexProgress = ((progress - 0.72) / 0.28).clamp(0.0, 1.0);
    if (apexProgress > 0) {
      final double scale = 0.6 + 0.4 * apexProgress;
      final apexDiamond = Path()
        ..moveTo(centerX, topY - 7 * scale)
        ..lineTo(centerX + 5 * scale, topY)
        ..lineTo(centerX, topY + 7 * scale)
        ..lineTo(centerX - 5 * scale, topY)
        ..close();
      canvas.drawPath(
        apexDiamond,
        Paint()
          ..color = accentColor.withValues(alpha: apexProgress)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ScrapTyreLeafTreePainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.progress != progress;
  }
}
