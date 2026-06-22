import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomToast extends StatefulWidget {
  final Color? backgroundColor;
  final Color borderColor;
  final Color? textColor;
  final Color? iconColor;
  final IconData? prefixIcon;
  final String text;
  final bool visible;

  const CustomToast({
    super.key,
    this.backgroundColor = Colors.blue,
    this.borderColor = Colors.transparent,
    this.textColor = Colors.white,
    this.iconColor = const Color.fromRGBO(185, 28, 28, 1),
    this.prefixIcon,
    required this.text,
    required this.visible,
  });

  @override
  State<CustomToast> createState() => _CustomToastState();
}

class _CustomToastState extends State<CustomToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
 
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
 
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    ));
 
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    ));
 
    if (widget.visible) _controller.forward();
  }

  void didUpdateWidget(CustomToast oldToast){
    super.didUpdateWidget(oldToast);
 
    if (widget.visible && !oldToast.visible) {
      _controller.forward();
    } else if (!widget.visible && oldToast.visible) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(36),
            border: Border.all(color: widget.borderColor),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: .center,
              children: [
                Icon(widget.prefixIcon, size: 18, color: widget.iconColor),
                Gap(4),
                Text(
                  widget.text,
                  style: TextStyle(
                    color: widget.textColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
