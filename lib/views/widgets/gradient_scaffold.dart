import 'package:flutter/material.dart';
import '../../core/const/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.white,
              AppColor.secondaryColor.withOpacity(0.1),
            ],
          ),
        ),
        child: child,
      ),
    );
  }
}
