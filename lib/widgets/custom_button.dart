import "package:flutter/material.dart";

Widget customButton({
  Color? mainColor,
  String? theTitle,
  Color? subColor,
  IconData? theIcon,
  Color? iconColor,
  void Function()? onPressed,
}) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      height: 34,
      width: 180,
      decoration: BoxDecoration(
        color: mainColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              theTitle!,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              height: 26,
              width: 26,
              decoration: BoxDecoration(shape: BoxShape.circle, color: subColor),
              child: Icon(theIcon, color: iconColor),
            ),
          ],
        ),
      ),
    ),
  );
}
