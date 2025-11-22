// import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ProjectPage extends StatefulWidget {
//   const ProjectPage({super.key});

//   @override
//   State<ProjectPage> createState() => _ProjectPageState();
// }

// class _ProjectPageState extends State<ProjectPage> {
//  final CarouselSliderController _controller = CarouselSliderController();


//   int _current = 0;

//   /// Project data list
//   final List<Map<String, String>> projects = [
//     {
//       "title": "Tarteel Academy",
//       "image": "https://picsum.photos/600/400?1",
//     },
//     {
//       "title": "Quran App",
//       "image": "https://picsum.photos/600/400?2",
//     },
//     {
//       "title": "Initiation App",
//       "image": "https://picsum.photos/600/400?3",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// LEFT SIDE ― Title + Subtitle
//           SizedBox(
//             width: 0.45.sw,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "My Projects",
//                   style: TextStyle(
//                     fontSize: 34.sp,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//                 Text(
//                   "Showcasing apps I've built.",
//                   style: TextStyle(
//                     fontSize: 18.sp,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           SizedBox(width: 20.w),

//           /// RIGHT SIDE ― Dynamic Project Title + Carousel + Arrows
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 /// Project Title (changes with slide)
//                 Text(
//                   projects[_current]["title"]!,
//                   style: TextStyle(
//                     fontSize: 24.sp,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 SizedBox(height: 10.h),

//                 /// Carousel
//                 CarouselSlider(
//                   items: projects
//                       .map(
//                         (p) => ClipRRect(
//                           borderRadius: BorderRadius.circular(16),
//                           child: Image.network(
//                             p["image"]!,
//                             fit: BoxFit.cover,
//                             width: double.infinity,
//                           ),
//                         ),
//                       )
//                       .toList(),
//                   carouselController: _controller,
//                   options: CarouselOptions(
//                     height: 330.h,
//                     enlargeCenterPage: true,
//                     viewportFraction: 0.9,
//                     autoPlay: false,
//                     onPageChanged: (index, reason) {
//                       setState(() => _current = index);
//                     },
//                   ),
//                 ),

//                 SizedBox(height: 10.h),

//                 /// Arrows < >
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     /// Previous Image
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back_ios_new),
//                       onPressed: () {
//                         _controller.previousPage();
//                       },
//                     ),

//                     SizedBox(width: 20),

//                     /// Next Image
//                     IconButton(
//                       icon: const Icon(Icons.arrow_forward_ios),
//                       onPressed: () {
//                         _controller.nextPage();
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portfolio/core/const/app_colors.dart';
import 'package:portfolio/viewmodels/project_view_model.dart';
import 'package:provider/provider.dart';
import '../widgets/app_text.dart';
import '../widgets/custom_button.dart';
import '../widgets/section_header.dart';

class ProjectPage extends StatelessWidget {
  ProjectPage({super.key});

  final CarouselSliderController _carouselController = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, ),
          child: isMobile ? _mobileLayout(context) : _webLayout(context),
        );
      },
    );
  }

  // ---------------- WEB / DESKTOP LAYOUT ---------------- //
  Widget _webLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // LEFT SIDE
        SizedBox(
          width: 0.48.sw,
          child: _leftContent(),
        ),

        SizedBox(width: 30.w),
        // RIGHT SIDE
        SizedBox(
          width: 0.40.sw,
          child: _rightCarousel(context),
        ),
      ],
    );
  }

  // ---------------- MOBILE LAYOUT ---------------- //
  Widget _mobileLayout(BuildContext context) {
    return Column(
      children: [
        _rightCarousel(context),
        SizedBox(height: 30.h),
        _leftContent(),
      ],
    );
  }

  // ---------------- LEFT CONTENT ---------------- //

  Widget _leftContent() {
    return Consumer<ProjectViewModel>(
      builder: (context, provider, child) {
        final project = provider.projectList[provider.currentCount];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: "My Projects",
              subtitle: "Turning concepts into real, working applications",
            ),

            SizedBox(height: 25.h),

            AppText(
              project.title,
              type: AppTextType.title,
              color: AppColor.primaryColor,
            ),

            SizedBox(height: 12.h),

            AppText(
              project.description,
              type: AppTextType.body,
              color: Colors.black87,
            ),

            SizedBox(height: 15.h),

            Wrap(
              spacing: 10.w,
              runSpacing: 10.h,
              children: project.techUsed
                  .map(
                    (tech) => Chip(
                      label: Text(tech),
                      backgroundColor: AppColor.primaryColor.withOpacity(0.18),
                    ),
                  )
                  .toList(),
            ),

            SizedBox(height: 20.h),

            if (project.playstore.isNotEmpty)
              CustomButton(
                text: "View on Play Store",
                onPressed: () {},
              ),
          ],
        );
      },
    );
  }

  // ---------------- RIGHT CAROUSEL ---------------- //
  Widget _rightCarousel(BuildContext context) {
    return Consumer<ProjectViewModel>(
      builder: (context, provider, child) {
        return Column(
          children: [
            CarouselSlider.builder(
              carouselController: _carouselController,
              itemCount: provider.projectList.length,
              itemBuilder: (context, index, realIndex) {
                final project = provider.projectList[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    project.image,
                    width: double.infinity,
                    height: 500.h,
                    fit: BoxFit.cover,
                  ),
                );
              },
              options: CarouselOptions(
                height: 450.h,
                enlargeCenterPage: true,
                viewportFraction: 0.75,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 20),
                onPageChanged: (index, reason) {
                  provider.updateCurrentCount(index);
                },
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    _carouselController.previousPage();
                  },
                ),

                SizedBox(width: 20.w),

                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios),
                  onPressed: () {
                    _carouselController.nextPage();
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
