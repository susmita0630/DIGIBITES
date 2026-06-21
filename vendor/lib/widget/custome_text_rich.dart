import 'package:flutter/material.dart';

Widget customeTextRich({required String title}) {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: title,
          style: const TextStyle(
            color: Color(0xFF333333),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const TextSpan(
          text: '*',
          style: TextStyle(
            color: Color(0xFFB00020),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
