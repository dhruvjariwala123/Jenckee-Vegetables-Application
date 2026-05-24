import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  final String text;
  final bool isSecure;
  final TextEditingController controller;
  final double? maxWidth;
  final IconData? icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const MyTextFormField(
      {super.key,
      required this.text,
      required this.isSecure,
      required this.controller,
      required this.maxWidth,
      this.icon,
      this.keyboardType,
      this.validator});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: maxWidth,
      child: TextFormField(
        controller: controller,
        obscureText: isSecure,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          label: Text(text),
          border: const OutlineInputBorder(),
          icon: Icon(icon),
        ),
      ),
    );
  }
}
