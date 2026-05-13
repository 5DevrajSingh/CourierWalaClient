import 'package:flutter/material.dart';

class Porteranimation extends StatefulWidget {
  const Porteranimation({super.key});

  @override
  State<Porteranimation> createState() => _PorteranimationState();
}

class _PorteranimationState extends State<Porteranimation> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double> scaleAnim;
  late Animation<double> rotateAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    scaleAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    rotateAnim = Tween<double>(begin: -1, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  Widget animatedItem({
    required Widget child,
    required double left,
    required double top,
    double? right,
    double? bottom,
  }) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Positioned(
          left: left,
          top: top,
          right: right,
          bottom: bottom,
          child: Transform.scale(
            scale: scaleAnim.value,
            child: Transform.rotate(
              angle: rotateAnim.value * 3.14, // clockwise
              child: child,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
