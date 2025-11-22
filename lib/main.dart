import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/project_view_model.dart';
import 'viewmodels/sidebar_view_model.dart';
import 'views/portfolio_home.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectViewModel()),
        ChangeNotifierProvider(create: (_) => SidebarViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1920, 1080), // Desktop resolution base
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Modern Portfolio",
          home: const PortfolioHome(),
        );
      },
    );
  }
}
