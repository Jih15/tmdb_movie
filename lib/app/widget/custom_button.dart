import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final double? labelSize;
  final Color? backgroundColor;
  final Color borderColor;
  final Color? textColor;
  final double? borderRadius;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.labelSize = 13,
    this.backgroundColor = const Color.fromRGBO(63, 85, 198, 1),
    required this.borderColor,
    this.textColor = Colors.white,
    this.borderRadius = 8.0,
    this.isLoading = false
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        side: BorderSide(color: borderColor, width: 0.5),
        elevation: 0,
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(fontSize: labelSize, color: textColor),
      ),
    );
  }
}
