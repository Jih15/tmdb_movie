import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomToast extends StatelessWidget {
  final Color? backgroundColor;
  final Color borderColor;
  final Color? textColor;
  final Color? iconColor;
  final IconData? prefixIcon;
  final String text;

  const CustomToast({
    super.key,
    this.backgroundColor = Colors.blue,
    this.borderColor = Colors.transparent,
    this.textColor = Colors.white,
    this.iconColor = const Color.fromRGBO(185, 28, 28, 1),
    this.prefixIcon,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: borderColor),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Icon(
              prefixIcon,
              size: 18,
              color: iconColor,
            ),
            Gap(4),
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500,
                fontSize: 12
              ),
            ),
          ],
        ),
      ),
    );
  }
}
