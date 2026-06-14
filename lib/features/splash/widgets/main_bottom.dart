import 'package:flutter/material.dart';

class MainBottom extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Widget? icon;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final double? fontSize;
  final Color? fontColor;
  final Color? boxColor;
  final double? boxHeight;
  final double? boxWight;
  const MainBottom({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.fontWeight,
    this.fontStyle,
    this.fontSize = 14.0,
    this.fontColor = Colors.white,
    this.boxColor = const Color(0xff622cf4),
    this.boxHeight = 50.0,
    this.boxWight = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: boxWight,
        height: boxHeight,
        decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: boxColor!.withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                color: fontColor,
                fontSize: fontSize,
                fontWeight: fontWeight,
                fontStyle: fontStyle,
              ),
            ),

            if (icon != null) Positioned(right: 0, child: icon!),
          ],
        ),
      ),
    );
  }
}
