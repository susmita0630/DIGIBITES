import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CommonChipCard extends StatelessWidget {
  String title;
  CommonChipCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Chip(
        padding: const EdgeInsets.only(left: 3, right: 3),
        backgroundColor: const Color(0xFFF0F7EF),
        labelPadding: const EdgeInsets.all(0),
        side: const BorderSide(color: Color(0xFF046961)),
        label: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF046961),
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
        ));
  }
}
