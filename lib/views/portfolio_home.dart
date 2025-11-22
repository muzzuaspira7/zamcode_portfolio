import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portfolio/views/pages/about.dart';
import 'pages/home.dart';
import 'pages/project.dart';
import 'sidebar.dart';
import 'widgets/gradient_scaffold.dart';
import 'widgets/social_bar.dart';
import 'widgets/wave_animation.dart';
class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  int _selectedIndex = 0;
  late GlobalKey<FullScreenWaveTransitionState> _waveKey;

  @override
  void initState() {
    super.initState();
    _waveKey = GlobalKey<FullScreenWaveTransitionState>();
  }

  void _onTabChange(int index) {
    if (index == _selectedIndex) return;
    _waveKey.currentState?.startTransition(index);
  }

  void _swapPage(int newIndex) {
    setState(() {
      _selectedIndex = newIndex;
    });
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return ProjectPage(key: ValueKey(0));
      case 1:
        return const AboutPage(key: ValueKey(1));
      default:
        return const HomePage(key: ValueKey(2));
    }
  }

  @override
  Widget build(BuildContext context) {
    return FullScreenWaveTransition(
      key: _waveKey,
      onPageChange: _swapPage,
      child: GradientBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent, 
          body: SafeArea(
            child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Stack(
                children: [
                  Column(
                    children: [
                      const SocialBar(),
                      Expanded(
                        child: _getPage(_selectedIndex),
                      ),
                    ],
                  ),
              
                  Align(
                    alignment: Alignment.centerRight,
                    child: Sidebar(onTabSelected: _onTabChange),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
