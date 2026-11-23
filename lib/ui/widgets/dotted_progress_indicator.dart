import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:mimemo/core/extension/context_extension.dart';

class DottedProgressIndicator extends StatelessWidget {
  const new({
    super.key,
    this.height = 8,
    this.progress = 0.5,
    this.spacing = 4,
    this.segmentsCount = 3,
    this.color,
    this.backgroundColor,
    this.radius = 3,
    this.inactiveSegmentHeight = 5,
  });

  final double height;
  final double progress;
  final double spacing;
  final int segmentsCount;
  final Color? color;
  final Color? backgroundColor;
  final double radius;
  final double inactiveSegmentHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: CustomPaint(
        painter: _DottedProgressCustomPainter(
          progress: progress,
          spacing: spacing,
          segmentsCount: segmentsCount,
          color: color ?? context.colorSet.ink,
          backgroundColor: backgroundColor ?? context.colorSet.line,
          radius: radius,
          inactiveSegmentHeight: inactiveSegmentHeight,
        ),
      ),
    );
  }
}

class _DottedProgressCustomPainter extends CustomPainter {
  new({
    required this.inactiveSegmentHeight,
    required this.radius,
    required this.backgroundColor,
    required this.color,
    required this.progress,
    required this.spacing,
    required this.segmentsCount,
  });

  final int segmentsCount;
  final double spacing;
  final double progress;
  final Color color;
  final Color backgroundColor;
  final double radius;
  final double inactiveSegmentHeight;

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = inactiveSegmentHeight
      ..style = PaintingStyle.fill;
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = size.height
      ..style = PaintingStyle.fill;
    final stepWidth = size.width / segmentsCount + spacing / segmentsCount;
    final segmentWidth = stepWidth - spacing - spacing / segmentsCount;
    final progressStepValue = progress * size.width;
    for (var i = 0; i < segmentsCount; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(stepWidth * i, 0, segmentWidth, size.height),
          const Radius.circular(8),
        ),
        bgPaint,
      );
      if (stepWidth * (i + 1) - progressStepValue < stepWidth) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              stepWidth * i,
              0,
              progressStepValue > stepWidth * (i + 1)
                  ? segmentWidth
                  : stepWidth * (i + 1) - progressStepValue,
              size.height,
            ),
            const Radius.circular(8),
          ),
          progressPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DottedProgressCustomPainter old) {
    return old.progress != progress ||
        old.segmentsCount != segmentsCount ||
        old.color != color ||
        old.radius != radius ||
        old.inactiveSegmentHeight != inactiveSegmentHeight ||
        old.backgroundColor != backgroundColor ||
        old.spacing != spacing;
  }
}
