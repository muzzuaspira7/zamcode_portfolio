import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/app_text.dart';
import '../widgets/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: 0.5.sw,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
                        const AppText(
            "Hello, I am",
            type: AppTextType.body,
            color: Colors.black,
            size: 35,
            fontWeight: FontWeight.normal
          ),
          SizedBox(height: 5.h,),
              const AppText(
            "MOHAMMED MUZAMMIL",
            type: AppTextType.title,
            color: Colors.black,
            size: 55,
            fontWeight: FontWeight.normal,
          ),
          SizedBox(height: 5.h,),

          
                          const AppText(
            "C R O S S   P L A T F O R M   D E V E L O P E R",
            type: AppTextType.body,
            color: Colors.black,
            size: 30,
            fontWeight: FontWeight.normal
          ),
          SizedBox(height: 10.h,),
          
                          const AppText(
            "I am a passionate Flutter developer with 2+ years of experience, building modern and high-performance applications. Skilled in state management, API integration, and clean architecture, I craft elegant, maintainable solutions while continuously exploring new technologies to bring ideas to life.",
            type: AppTextType.body,
            color: Colors.black,
            size: 18,
            fontWeight: FontWeight.normal
          ),

          SizedBox(height: 20.h,),
          
          CustomButton(
            text: "Download CV",
            onPressed: () => print("Clicked"),
          ),
          
            ],
          ),
        ),
              Image.asset("assets/images/phone.png", width: 0.4.sw,),
              // SizedBox(width: 10.w,)
      
      ],
    );
  }
}
