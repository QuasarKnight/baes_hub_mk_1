import 'package:flutter/material.dart';

message(BuildContext? context, String information, Color infoType) {
  return ScaffoldMessenger.of(context!).showSnackBar(
    SnackBar(
      backgroundColor: infoType,
      content: Text(information, style: TextStyle(color: Colors.white)),
    ),
  );
}
