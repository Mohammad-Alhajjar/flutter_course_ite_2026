import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.textFieldController,
    required this.textFieldLabel,
  });
  final TextEditingController textFieldController;
  final String textFieldLabel;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textFieldController,
      decoration: InputDecoration(
        labelText: textFieldLabel,
        border: OutlineInputBorder(),
      ),
    );
  }
}
