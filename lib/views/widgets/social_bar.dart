import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../core/const/app_colors.dart';

class SocialBar extends StatelessWidget implements PreferredSizeWidget {
  const SocialBar({super.key, this.height = 60});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 30.w),
     
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _iconButton(Bootstrap.github, 'https://facebook.com'),
          SizedBox(width: 20.w),
          _iconButton(Bootstrap.twitter, 'https://twitter.com'),
          SizedBox(width: 20.w),
          _iconButton(Bootstrap.linkedin, 'https://linkedin.com'),
          SizedBox(width: 20.w),
          _iconButton(Bootstrap.facebook, 'https://github.com'),
        ],
      ),
    );
  }

  Widget _iconButton(IconData iconData, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          // open url in browser
        },
        child: Container(
          padding: EdgeInsets.all(8.w),
        
          child: Icon(
            iconData,
            color: AppColor.darkColor,
            size: 25.sp,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height.h);
}
