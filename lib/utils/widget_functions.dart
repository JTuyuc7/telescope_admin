import 'package:flutter/material.dart';

showSingleTextInputDialog({
  required BuildContext context,
  required String title,
  String posBtnText = 'OK',
  String negBtnText = 'Close',
  required Function(String) onSubmit,
}) {
  // Implementation of the dialog to show a single text input field}) {
  final controller = TextEditingController();
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: 'Enter value'),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(negBtnText),
        ),
        ElevatedButton(
          onPressed: () {
            onSubmit(controller.text);
            Navigator.pop(context);
          },
          child: Text(posBtnText),
        ),
      ],
    ),
  );
}

showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}