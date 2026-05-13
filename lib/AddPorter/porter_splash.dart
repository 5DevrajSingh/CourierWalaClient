
import 'package:flutter/material.dart';
import 'dart:math';

import 'dashboard.dart';



class PorterSplash extends StatefulWidget {
  const PorterSplash({super.key});

  @override
  State<PorterSplash> createState() => _PorterSplashState();
}

class _PorterSplashState extends State<PorterSplash>
    with TickerProviderStateMixin {

  bool locationIcons = true;

  late AnimationController _iconController;
  late AnimationController _textController;
  late AnimationController _pinController;

  late Animation<Offset> textSlideAnim;
  late Animation<Offset> pinSlide;
  late Animation<double> pinScale;

  @override
  void initState() {
    super.initState();

    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _pinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    /// TEXT
    textSlideAnim = Tween<Offset>(
      begin: const Offset(-2.5, 0),
      end: const Offset(0, 0),
    ).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeOutCubic,
      ),
    );

    /// PIN
    pinSlide = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(1.75, 0.3),
    ).animate(
      CurvedAnimation(
        parent: _pinController,
        curve: Curves.easeInOutCubic,
      ),
    );

    pinScale = Tween<double>(
      begin: 1.0,
      end: 0.4,
    ).animate(
      CurvedAnimation(
        parent: _pinController,
        curve: Curves.easeInOutCubic,
      ),
    );

    /// START FLOW
    _iconController.forward();

    _iconController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 200), () {
          _iconController.reverse();
        });
      } else if (status == AnimationStatus.dismissed) {
        setState(() {
          locationIcons = false;
        });

        _textController.forward();

        Future.delayed(const Duration(milliseconds: 300), () {
          _pinController.forward();
        });
      }
    });

    _pinController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 1500), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => Dashboard()),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _iconController.dispose();
    _textController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff0D47A1),
              Color(0xff1976D2),
              Color(0xff42A5F5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SizedBox(
            height: 320,
            width: double.infinity,
            child: LayoutBuilder(
              builder: (context, constraints) {

                final centerX = constraints.maxWidth / 2 - 60;
                final centerY = constraints.maxHeight / 2 - 60;

                final radius = 75.0;
                final step = (2 * pi) / 6;

                List<String> icons = [
                  "assets/porter/milstone.png",
                  "assets/porter/bike1.png",
                  "assets/porter/box2.png",
                  "assets/porter/truck1.png",
                  "assets/porter/box1.png",
                  "assets/porter/bike.png",
                ];

                return Stack(
                  children: [

                    /// 🔥 ICONS
                    if (locationIcons)
                      Stack(
                        children: [

                          /// Glow
                          Positioned(
                            left: centerX - 30,
                            top: centerY - 30,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.08),
                              ),
                            ),
                          ),

                          for (int i = 0; i < icons.length; i++)
                            AnimatedBuilder(
                              animation: _iconController,
                              builder: (context, _) {

                                /// stagger delay
                                final delayed = (_iconController.value - (i * 0.05))
                                    .clamp(0.0, 1.0);

                                final t = Curves.easeOutBack.transform(delayed);

                                final angle = i * step;

                                final endX = centerX + radius * cos(angle);
                                final endY = centerY + radius * sin(angle);

                                final dx = centerX + (endX - centerX) * t;
                                final dy = centerY + (endY - centerY) * t;

                                final scale = 0.6 + (0.4 * delayed);

                                return Positioned(
                                  left: dx,
                                  top: dy,
                                  child: Opacity(
                                    opacity: delayed,
                                    child: Transform.scale(
                                      scale: scale,
                                      child: Transform.rotate(
                                        angle: (1 - delayed) * 0.5,
                                        child: SizedBox(
                                          width: 80,
                                          height: 80,
                                          child: Image.asset(icons[i]),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),

                          /// Center Pin
                          Positioned(
                            left: centerX,
                            top: centerY,
                            child: Image.asset(
                              "assets/porter/location_pin.png",
                              height: 60,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),

                    /// 🔥 MOVING PIN
                    if (!locationIcons)
                      Positioned(
                        left: centerX,
                        top: centerY,
                        child: SlideTransition(
                          position: pinSlide,
                          child: ScaleTransition(
                            scale: pinScale,
                            child: Image.asset(
                              "assets/porter/location_pin.png",
                              height: 65,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                    /// 🔥 TEXT
                    Center(
                      child: SlideTransition(
                        position: textSlideAnim,
                        child: FadeTransition(
                          opacity: _textController,
                          child: const Text(
                            "PORTER",
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 5,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black26,
                                  offset: Offset(0, 4),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void showCustomBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // 👈 IMPORTANT
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20), // 🔥 rounded top
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// 🔹 DRAG HANDLE (premium feel)
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 15),

              /// 🔹 TITLE
              const Text(
                "Select Option",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              /// 🔹 OPTIONS
              ListTile(
                leading: Icon(Icons.location_on_outlined),
                title: Text("Use Current Location"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: Icon(Icons.map_outlined),
                title: Text("Select on Map"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}