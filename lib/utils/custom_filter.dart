import 'package:flutter/services.dart';

FilteringTextInputFormatter doubleFormatter = FilteringTextInputFormatter.allow(
  RegExp(r'^\d*.?\d*'),
);

class DecimalTextInputFormatter extends TextInputFormatter {
  final int decimalRange;
  DecimalTextInputFormatter({required this.decimalRange})
    : assert(decimalRange >= 0);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) {
      return newValue;
    }
    final regExp = RegExp(r'^d*\.?\d*$');
    if (!regExp.hasMatch(text)) {
      return oldValue;
    }
    if (text.contains('.')) {
      final parts = text.split('.');
      if (parts.length > 1 && parts[1].length > decimalRange) {
        return oldValue;
      }
    }
    return newValue;
  }
}
