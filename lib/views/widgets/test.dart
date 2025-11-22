import 'package:flutter/material.dart';

class ThreeDCarousel extends StatefulWidget {
  final List<Widget> items;
  final double height;

  const ThreeDCarousel({
    super.key,
    required this.items,
    this.height = 300,
  });

  @override
  State<ThreeDCarousel> createState() => _ThreeDCarouselState();
}

class _ThreeDCarouselState extends State<ThreeDCarousel> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.6, 
      initialPage: 0,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.items.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double value = 0;

              if (_pageController.hasClients) {
                value = (_pageController.page ?? _pageController.initialPage.toDouble()) - index.toDouble();
                value = (value * 0.3).clamp(-1.0, 1.0);
              }

              double scale = (1 - value.abs() * 0.2).clamp(0.8, 1.0);
              double angle = value * 0.5; 
              double translateY = value.abs() * 20; 

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..translate(0.0, translateY)
                  ..scale(scale)
                  ..rotateY(angle),
                child: child,
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: widget.items[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
