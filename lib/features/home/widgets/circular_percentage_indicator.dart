import 'package:flutter/material.dart';
import '../../../core/core.dart';

class CircularPercentageIndicator extends StatefulWidget {
  final double percentage;
  final double size;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;
  final TextStyle? textStyle;
  final String suffix;
  final double? fontSize;
  final Color? fontColor;

  const CircularPercentageIndicator({
    super.key,
    required this.percentage,
    this.size = 80,
    this.progressColor = Colors.white,
    this.backgroundColor = const Color(0xFF7C3AED), // Purple
    this.strokeWidth = 5,
    this.textStyle,
    this.suffix = '%',
    this.fontSize = 10.0,
    this.fontColor = Colors.white,
  }) : assert(
         percentage >= 0 && percentage <= 100,
         'Percentage must be between 0 and 100',
       );

  @override
  State<CircularPercentageIndicator> createState() =>
      _CircularPercentageIndicatorState();
}

class _CircularPercentageIndicatorState
    extends State<CircularPercentageIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
  }

  void _setupAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: widget.percentage).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(CircularPercentageIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.percentage != widget.percentage) {
      _controller.dispose();
      _setupAnimation();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Custom Paint for Circle
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _CirclePainter(
                  percentage: _animation.value,
                  progressColor: widget.progressColor,
                  backgroundColor: widget.backgroundColor,
                  strokeWidth: widget.strokeWidth,
                ),
              ),

              // Center Text
              CustomText(
                text: '${_animation.value.toStringAsFixed(0)}${widget.suffix}',
                fontSize: widget.fontSize,
                color: widget.fontColor,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double percentage;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  _CirclePainter({
    required this.percentage,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw Background Circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
          .withAlpha(80) // Semi-transparent
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw Progress Arc
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Calculate sweep angle (0 to 360 degrees = 0 to 2π)
    final sweepAngle = (percentage / 100) * 2 * 3.14159;
    const startAngle = -3.14159 / 2; // Start from top

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CirclePainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
