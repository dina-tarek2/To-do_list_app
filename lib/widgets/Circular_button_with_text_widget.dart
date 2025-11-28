import 'package:flutter/material.dart';

class CircularButtonWithText extends StatelessWidget {
  const CircularButtonWithText({
    super.key,
    required this.text,
    this.textColor,
    required this.backgroundColor,
    required this.onPressed,
    required this.padding,
    this.width,
  });

  final String text;
  final Color? textColor;
  final Color backgroundColor;
  final VoidCallback onPressed;
  final double padding;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor ?? Colors.white,
          padding: EdgeInsets.all(padding),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15.0,
          ),
        ),
      ),
    );
  }
}
