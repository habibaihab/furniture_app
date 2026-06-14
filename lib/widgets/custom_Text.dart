import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
   CustomText({super.key, required this.text, required this.fontSize, required this.fontWeight, required this.color});

  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final int color;

  @override
  Widget build(BuildContext context) {
    return Text(text,style: GoogleFonts.inter(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: Color(color)
    ),);
  }
}
