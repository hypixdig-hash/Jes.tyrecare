import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

/// Renders the signature stacked recycled-tyre Christmas tree silhouette
/// crowned with a gold topper, matching the JES Tyre Care x MAYINARC design.
class TyreTreeGraphic extends StatelessWidget {
  final double width;
  final double height;
  final Color tyreStrokeColor;
  final Color topperColor;

  const TyreTreeGraphic({
    super.key,
    this.width = 240,
    this.height = 280,
    this.tyreStrokeColor = AppColors.primary,
    this.topperColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _TyreTreePainter(
          tyreStrokeColor: tyreStrokeColor,
          topperColor: topperColor,
        ),
      ),
    );
  }
}

class _TyreTreePainter extends CustomPainter {
  final Color tyreStrokeColor;
  final Color topperColor;

  _TyreTreePainter({
    required this.tyreStrokeColor,
    required this.topperColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const int rows = 13;
    final double topperRadius = size.width * 0.042;
    final double topMargin = topperRadius * 2.4;
    final double availableHeight = size.height - topMargin - 8;
    final double rowSpacing = availableHeight / rows;
    final double tyreRadius = rowSpacing * 0.44;

    final double centerX = size.width / 2;

    // Gold topper circle
    final topperPaint = Paint()
      ..color = topperColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(centerX, topperRadius + 2),
      topperRadius,
      topperPaint,
    );

    // Subtle vertical connector from topper to first tyre
    final stemPaint = Paint()
      ..color = tyreStrokeColor.withValues(alpha: 0.7)
      ..strokeWidth = 1.4;
    canvas.drawLine(
      Offset(centerX, topperRadius * 2 + 2),
      Offset(centerX, topMargin),
      stemPaint,
    );

    // Tyre ring stroke paint
    final ringPaint = Paint()
      ..color = tyreStrokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final innerRingPaint = Paint()
      ..color = tyreStrokeColor.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    for (int row = 0; row < rows; row++) {
      final int count = row + 1;
      final double y = topMargin + row * rowSpacing + tyreRadius;
      final double horizontalStep = tyreRadius * 2.02;
      final double totalRowWidth = (count - 1) * horizontalStep;
      final double startX = centerX - totalRowWidth / 2;

      for (int col = 0; col < count; col++) {
        final double x = startX + col * horizontalStep;
        final center = Offset(x, y);
        canvas.drawCircle(center, tyreRadius, ringPaint);
        canvas.drawCircle(center, tyreRadius * 0.48, innerRingPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TyreTreePainter oldDelegate) {
    return oldDelegate.tyreStrokeColor != tyreStrokeColor ||
        oldDelegate.topperColor != topperColor;
  }
}
