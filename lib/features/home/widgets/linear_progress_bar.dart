import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LinearProgressBar extends StatefulWidget {
  final double percentage;
  final double height;
  final Color progressColor;
  final Color backgroundColor;
  final double borderRadius;
  final Duration animationDuration;
  final bool showPercentageText;

  const LinearProgressBar({
    super.key,
    required this.percentage,
    this.height = 8,
    this.progressColor = const Color(0xFF0087FF),
    this.backgroundColor = const Color(0xFFE5E7EB),
    this.borderRadius = 20,
    this.animationDuration = const Duration(milliseconds: 1200),
    this.showPercentageText = false,
  }) : assert(
         percentage >= 0 && percentage <= 100,
         'Percentage must be between 0 and 100',
       );

  @override
  State<LinearProgressBar> createState() => _LinearProgressBarState();
}

class _LinearProgressBarState extends State<LinearProgressBar>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
  }

  void _setupAnimation() {
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: widget.percentage).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(LinearProgressBar oldWidget) {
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Progress Bar
            Container(
              height: widget.height.h,
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: Row(
                  children: [
                    // Progress Fill
                    Expanded(
                      flex: _animation.value.toInt(),
                      child: Container(color: widget.progressColor),
                    ),
                    // Remaining
                    Expanded(
                      flex: (100 - _animation.value).toInt(),
                      child: Container(color: Colors.transparent),
                    ),
                  ],
                ),
              ),
            ),

            // Percentage Text (Optional)
            if (widget.showPercentageText) ...[
              SizedBox(height: 8.h),
              Text(
                '${_animation.value.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: widget.progressColor,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
