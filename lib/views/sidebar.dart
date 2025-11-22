import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/const/app_colors.dart';
import '../viewmodels/sidebar_view_model.dart';

class Sidebar extends StatelessWidget {
   final Function(int)? onTabSelected;
  const Sidebar({super.key, this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Consumer<SidebarViewModel>(
      builder: (context, vm, _) {
        return Container(
          height: 0.50.sh,
          width: 0.07.sw,
          decoration: BoxDecoration(
            color: AppColor.darkColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 20.r,
                  offset: Offset(0, 8.h)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(vm.pages.length, (index) {
              final selected = vm.selectedIndex == index;

              final iconData = _getIconForIndex(index);

              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    vm.selectIndex(index);
                    if (onTabSelected != null) onTabSelected!(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: selected ? 85.w : 85.w,
                    height: selected ? 75.h : 75.h,
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColor.primaryColor
                          : Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 12.r,
                                offset: Offset(0, 4.h),
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      iconData,
                      color: selected ? AppColor.secondaryColor : Colors.grey,
                      size: selected ? 28.sp : 24.sp,
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.person;
      case 2:
        return Icons.work;
      case 3:
        return Icons.personal_injury_outlined;
      case 4:
        return Icons.contact_mail;
      default:
        return Icons.circle;
    }
  }
}
