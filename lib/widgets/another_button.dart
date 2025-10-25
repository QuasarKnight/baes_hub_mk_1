import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AnotherButton extends StatelessWidget {
  final String buttonName;
  VoidCallback onPressed;

  AnotherButton({super.key, required this.buttonName, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      color: const Color.fromARGB(255, 139, 86, 231),
      onPressed: onPressed,
      child: Text(buttonName, style: TextStyle(color: Colors.white)),
    );
  }
}
