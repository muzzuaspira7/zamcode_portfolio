import 'package:flutter/material.dart';
import '../../core/const/app_colors.dart';
import 'app_text.dart'; 

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color? titleColor;
  final Color? subtitleColor;
  final double? titleSize;
  final double? subtitleSize;
  final FontWeight? titleWeight;
  final FontWeight? subtitleWeight;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleColor,
    this.subtitleColor,
    this.titleSize,
    this.subtitleSize,
    this.titleWeight,
    this.subtitleWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title,
          type: AppTextType.title,
          color: titleColor ?? Colors.black87,
          size: titleSize ?? 50,
          fontWeight: titleWeight ?? FontWeight.normal,
        ),
        AppText(
          subtitle,
          type: AppTextType.body,
          color: subtitleColor ?? AppColor.primaryColor,
          size: subtitleSize ?? 26,
          fontWeight: subtitleWeight ?? FontWeight.w400,
        ),
      ],
    );
  }
}
