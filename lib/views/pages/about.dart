import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/app_text.dart';
import '../widgets/custom_button.dart';
import '../widgets/section_header.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cardData = [
      {
        "title": "Cross Platform",
        "desc": "Flutter apps for mobile, web & desktop.",
        "color": Colors.blueAccent,
      },
      {
        "title": "Clean UI/UX",
        "desc": "Intuitive and responsive designs.",
        "color": Colors.purpleAccent,
      },
      {
        "title": "Fast & Scalable",
        "desc": "Optimized code and high performance.",
        "color": Colors.orangeAccent,
      },
      {
        "title": "API Integration",
        "desc": "REST APIs, Firebase & backend services.",
        "color": Colors.greenAccent,
      },
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left side
        SizedBox(
          width: 0.48.sw,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SectionHeader(
                title: "About Me",
                subtitle: "Turning concepts into real, working applications",
              ),

              SizedBox(height: 25.h),
              const AppText(
                "I build cross-platform apps with a focus on clean UI, smooth performance, and real-world usability. Using Flutter, Firebase, and REST APIs, I create fast, reliable, and scalable experiences across mobile and web.",
                type: AppTextType.body,
                color: Colors.black87,
                size: 22,
              ),
              SizedBox(height: 30.h),

              // Grid of 4 buttons
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15.h,
                  crossAxisSpacing: 15.w,
                  childAspectRatio: 10 / 1.3,
                ),
                itemCount: cardData.length,
                itemBuilder: (context, index) {
                  final item = cardData[index];
                  return CustomButton(
                    text: item['title'] as String,
                    onPressed: () => print(item['title']),
                    width: 200.w,
                    height: 50.h,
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
          child: Center(child: Image.asset("assets/images/about.png")),
        ),
      ],
    );
  }
}
