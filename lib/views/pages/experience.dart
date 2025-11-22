import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:portfolio/core/const/app_colors.dart';
import '../widgets/app_text.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final experienceData = [
      {
        "title": "Flutter Developer",
        "company": "Kolan Infotech",
        "duration": "2025 - Present",
        "color": Colors.blueAccent,
      },
      {
        "title": "Flutter Developer",
        "company": "SoCorp",
        "duration": "2024 - 2025",
        "color": Colors.purpleAccent,
      },
      {
        "title": "Junior Flutter Developer",
        "company": "Aspira Sys",
        "duration": "2023 - 2024",
        "color": Colors.orangeAccent,
      },
      {
        "title": "Intern Developer",
        "company": "Freelance / Projects",
        "duration": "2022 - 2023",
        "color": Colors.greenAccent,
      },
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left side: Experience grid
        SizedBox(
          width: 0.48.sw,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppText(
                "My Experience",
                type: AppTextType.title,
                color: Colors.black87,
                size: 50,
              ),
              SizedBox(height: 15.h),
              AppText(
                "Crafting high-quality apps with Flutter",
                type: AppTextType.body,
                color: AppColor.primaryColor,
                size: 26,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 25.h),
              const AppText(
                "I have worked on diverse projects across mobile, web, and desktop using Flutter, Firebase, and REST APIs, building scalable and maintainable solutions.",
                type: AppTextType.body,
                color: Colors.black87,
                size: 22,
              ),
              SizedBox(height: 30.h),

              // Grid of 4 experience cards
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15.h,
                  crossAxisSpacing: 15.w,
                  childAspectRatio: 10 / 4, 
                ),
                itemCount: experienceData.length,
                itemBuilder: (context, index) {
                  final exp = experienceData[index];
                  return Container(
                    padding: EdgeInsets.all(15.w),
                    decoration: BoxDecoration(
                      color: exp['color'] as Color,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          exp['title']! as String,
                          type: AppTextType.title,
                          size: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(height: 5.h),
                        AppText(
                          exp['company']! as String,
                          type: AppTextType.body,
                          size: 16,
                          color: Colors.white70,
                        ),
                        AppText(
                          exp['duration']! as String,
                          type: AppTextType.body,
                          size: 14,
                          color: Colors.white70,
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),

        // Right side: Lottie animation
        SizedBox(
          width: 0.45.sw,
          child: Center(
            child: Lottie.asset(
              'assets/animation/about_animation.json',
              height: 600.h,
              width: 600.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
