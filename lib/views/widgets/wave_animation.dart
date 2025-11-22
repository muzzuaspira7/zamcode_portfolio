import 'package:flutter/material.dart';

class FullScreenWaveTransition extends StatefulWidget {
  final Widget child;
  final ValueChanged<int> onPageChange;

  const FullScreenWaveTransition({
    super.key,
    required this.child,
    required this.onPageChange,
  });

  @override
  FullScreenWaveTransitionState createState() =>
      FullScreenWaveTransitionState();
}

class FullScreenWaveTransitionState extends State<FullScreenWaveTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool _isAnimating = false;
  int _nextPage = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // Fast → slow easing
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic, // starts fast, slows at the end
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onPageChange(_nextPage); // swap page
        _controller.reverse(from: 1.0); // reveal
      } else if (status == AnimationStatus.dismissed) {
        _isAnimating = false; // ready for next click
      }
    });
  }

  /// Starts the transition
  void startTransition(int page) {
    if (_isAnimating) return;
    _nextPage = page;
    _isAnimating = true;

    // optional slight delay for smooth feel
    Future.delayed(const Duration(milliseconds: 50), () {
      if (mounted) _controller.forward(from: 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        widget.child,
        AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            // Right → left forward, left → right reverse
            double left = width * (1 - _animation.value);
            return Positioned(
              left: left,
              top: 0,
              width: width,
              height: height,
              child: Container(color: Colors.black),
            );
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
