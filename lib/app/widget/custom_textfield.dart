import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String hintText;
  final String? labelText;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final bool isError; 

  const CustomTextfield({
    super.key,
    required this.hintText,
    required this.controller,
    this.labelText,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.isError = false, 
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: labelText,
        floatingLabelStyle: TextStyle(
          fontSize: 16,
          color: isError ? Color.fromRGBO(239, 68, 68, 1) : Colors.grey,
        ),
        labelStyle: TextStyle(
          color: isError ? Color.fromRGBO(239, 68, 68, 1) : Colors.grey,
          fontSize: 13,
        ),
        hintText: hintText,
        suffixIcon: suffixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(300)),
          borderSide: isError
              ? const BorderSide(color: Color.fromRGBO(239, 68, 68, 1))
              : const BorderSide(color: Color.fromRGBO(238, 238, 238, 1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(300)),
          borderSide: isError
              ? const BorderSide(color: Color.fromRGBO(239, 68, 68, 1))
              : const BorderSide(color: Color.fromRGBO(63, 85, 198, 1)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(300)),
          borderSide: const BorderSide(color: Color.fromRGBO(239, 68, 68, 1)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(300)),
          borderSide: const BorderSide(color: Color.fromRGBO(239, 68, 68, 1)),
        ),
      ),
    );
  }
}