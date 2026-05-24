import 'package:flutter/material.dart';

class MyShowAlertDialogBox extends StatefulWidget {
  MyShowAlertDialogBox({
    super.key,
    required this.text,
    required this.onOk,
    required this.onCancle,
  });
  String text;
  void Function() onOk;
  void Function() onCancle;

  @override
  State<MyShowAlertDialogBox> createState() => _MyShowAlertDialogBoxState();
}

class _MyShowAlertDialogBoxState extends State<MyShowAlertDialogBox> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Text(widget.text),
      actions: [
        ElevatedButton(
            onPressed: widget.onOk,
            child: const Text(
              "ok",
              style: TextStyle(fontSize: 16),
            )),
        ElevatedButton(
            onPressed: widget.onCancle,
            child: const Text(
              "cancle",
              style: TextStyle(fontSize: 16),
            )),
      ],
    );
  }
}
