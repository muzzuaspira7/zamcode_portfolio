import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppTextType { title, body }

class AppText extends StatelessWidget {
  final String text;
  final AppTextType type;
  final double? size;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;

  const AppText(
    this.text, {
    super.key,
    this.type = AppTextType.body,
    this.size,
    this.color,
    this.fontWeight,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case AppTextType.title:
        return Text(
          text,
          textAlign: textAlign ?? TextAlign.start,
          style: GoogleFonts.cinzel(
            fontSize: size ?? 24,
            color: color ?? Colors.black,
            fontWeight: fontWeight ?? FontWeight.normal,
          ),
        );

      case AppTextType.body:
        return Text(
          text,
          textAlign: textAlign ?? TextAlign.start,
          style: GoogleFonts.montserrat(
            fontSize: size ?? 16,
            color: color ?? Colors.black87,
            fontWeight: fontWeight ?? FontWeight.normal,
          ),
        );
    }
  }
}
