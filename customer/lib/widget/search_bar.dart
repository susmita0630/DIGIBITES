import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:thali_customer/const/app_const.dart';

class ThaliSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Function(String) onSearch;
  final Function() onSettingsTap;

  const ThaliSearchBar({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onSearch,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50, // Adjust height as needed
      decoration: BoxDecoration(
        color: Colors.grey.shade200, // Customizable background color
        borderRadius: BorderRadius.circular(100),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: TextField(
              controller: controller,
              onChanged: onSearch,
              decoration: InputDecoration(
                hintText: hintText,
                prefixIcon: const Icon(FontAwesomeIcons.magnifyingGlass),
                hintStyle: const TextStyle(fontSize: 16, color: Colors.grey),

                border: InputBorder.none, // Remove default border
              ),
              style: const TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(width: 8), // Adjust spacing as needed
          const VerticalDivider(
            endIndent: 10,
            thickness: 2, // Thickness of the line in pixels
            color: Colors.grey, // Color of the line
            indent: 10,
            // Padding around the line
          ),
          InkWell(
            onTap: onSettingsTap,
            child: SvgPicture.asset("$ICON_IMAGE_PATH/settings.svg"),
          ),
        ],
      ),
    );
  }
}
