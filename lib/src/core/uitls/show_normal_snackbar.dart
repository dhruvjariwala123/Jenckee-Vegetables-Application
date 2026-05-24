import 'package:flutter/material.dart';

void showNormalSnackBar(
    {required BuildContext context,
    required Widget content,
    required Color backColor}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: content,
    backgroundColor: backColor,
    duration: const Duration(milliseconds: 1500), // 1.5 seconds
  ));
}
