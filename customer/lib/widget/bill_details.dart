import 'package:flutter/material.dart';
import 'package:thali_customer/const/text_style_const.dart';

class ThaliBillDetails extends StatelessWidget {
  final String title, subtitle;
  const ThaliBillDetails(
      {super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: ThalliTextStyle.poppins600
                .copyWith(fontSize: 16, color: Colors.black),
          ),
          Text(
            subtitle,
            style: ThalliTextStyle.poppins600
                .copyWith(fontSize: 16, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
