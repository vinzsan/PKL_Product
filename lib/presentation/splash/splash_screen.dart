import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _iconOpacity;
  late Animation<double> _iconPosition;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoPosition;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _iconOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.2, curve: Curves.easeIn),
      ),
    );

    _iconPosition = Tween<double>(begin: 0.0, end: -100.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.4, curve: Curves.easeInOut),
      ),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.easeIn),
      ),
    );

    _logoPosition = Tween<double>(begin: 300.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.easeOut),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimation();
    });
  }

  void _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    await _controller.forward();
    await Future.delayed(const Duration(milliseconds: 800));

    if (mounted) {
      _navigateToNextScreen();
    }
  }

  void _navigateToNextScreen() {
    final storage = Get.find<StorageService>();

    if (storage.isLoggedIn()) {
      // Sudah login → cek approved atau tidak
      if (storage.isUserApproved()) {
        // ✅ Ke MAIN_APPROVED (ada bottom nav)
        Get.offAllNamed(AppRoutes.MAIN_APPROVED);
      } else {
        // ✅ Ke MAIN_UNAPPROVED (ada bottom nav)
        Get.offAllNamed(AppRoutes.MAIN_UNAPPROVED);
      }
    } else {
      // Belum login → ke welcome page
      Get.offAllNamed(AppRoutes.ONBOARDING1);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double iconFinalOpacity = _iconOpacity.value;
            if (_logoOpacity.value > 0) {
              iconFinalOpacity = _iconOpacity.value * (1 - _logoOpacity.value);
            }

            return Stack(
              alignment: Alignment.center,
              children: [
                if (_logoOpacity.value < 1.0)
                  Transform.translate(
                    offset: Offset(_iconPosition.value, 0),
                    child: Opacity(
                      opacity: iconFinalOpacity,
                      child: Image.asset(
                        'assets/logo/logo_P.png',
                        height: 50,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.business,
                              size: 30,
                              color: Color(0xFF0D5EF4),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                Transform.translate(
                  offset: Offset(_logoPosition.value, 0),
                  child: Opacity(
                    opacity: _logoOpacity.value,
                    child: Image.asset(
                      'assets/logo/logo.png',
                      height: 50,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'PKL Hummatech',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D5EF4),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}