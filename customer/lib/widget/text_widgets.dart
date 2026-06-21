import 'package:flutter/material.dart';

Text largeText({required String title}) {
  return Text(
    title,
    style: const TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.w700,
    ),
  );
}

Text largeTextColor({required String title, required Color color}) {
  return Text(
    title,
    style: TextStyle(
      color: color,
      fontSize: 24,
      fontWeight: FontWeight.w700,
    ),
  );
}

Text mediumText({required String title}) {
  return Text(
    title,
    textAlign: TextAlign.center,
    style: const TextStyle(
      color: Color(0xFF666666),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  );
}

Text buttonText({required String title, Color? textColor}) {
  return Text(
    title,
    textAlign: TextAlign.center,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: textColor ?? Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  );
}

Text cardText({required String title}) {
  return Text(
    title,
    textAlign: TextAlign.center,
    overflow: TextOverflow.ellipsis,
    style: const TextStyle(
      color: Color(0xFF333333),
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  );
}

Text mediumTextAlign({required String title}) {
  return Text(
    title,
    textAlign: TextAlign.start,
    style: const TextStyle(
      color: Color(0xFF666666),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  );
}

Text mediumTextAlignBold({required String title}) {
  return Text(
    title,
    textAlign: TextAlign.start,
    style: const TextStyle(
      color: Color(0xFF666666),
      fontSize: 16,
      fontWeight: FontWeight.w800,
    ),
  );
}

Text smallText({required String title}) {
  return Text(title,
      textAlign: TextAlign.start,
      style: const TextStyle(
        color: Color(0xFF666666),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ));
}

Text appBarText({required String title}) {
  return Text(title,
      textAlign: TextAlign.start,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ));
}
