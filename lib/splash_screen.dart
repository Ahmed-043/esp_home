import 'dart:async';
import 'package:flutter/material.dart';

import 'home/home_controller.dart';
import 'home/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.controller,
    this.preload = true,
    this.autoNavigate = true,
  });

  final HomeController? controller;
  final bool preload;
  final bool autoNavigate;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulse;

  bool _isLoadedAndConnected = false;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulse = Tween<double>(begin: 0.92, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    if (widget.autoNavigate) {
      _preloadAndGo();
    }
  }

  Future<void> _preloadAndGo() async {
    final controller = widget.controller ?? HomeController();
    if (widget.preload) {
      await controller.init();
      await controller.dataLoaded;
    }

    if (!mounted) return;
    setState(() {
      _isLoadedAndConnected = true;
    });

    _navTimer = Timer(const Duration(milliseconds: 750), () {
      _goNext(controller);
    });
  }

  void _goNext(HomeController controller) {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: HomePage(controller: controller, initController: false),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;
    const successColor = Color(0xFF10B981);

    final bgGradient = isDark
        ? const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          )
        : const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FAFC), Color(0xFFE2E8F0)],
          );

    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subtextColor = isDark ? Colors.white70 : const Color(0xFF475569);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: bgGradient),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ScaleTransition(
                    scale: _pulse,
                    child: Container(
                      width: 110,
                      height: 110,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.black.withOpacity(0.04),
                        border: Border.all(
                          color: _isLoadedAndConnected
                              ? successColor.withOpacity(0.4)
                              : primaryColor.withOpacity(0.3),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (_isLoadedAndConnected
                                    ? successColor
                                    : primaryColor)
                                .withOpacity(isDark ? 0.25 : 0.15),
                            blurRadius: 30,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'ESP Home',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Smart Home Automation',
                    style: TextStyle(
                      color: subtextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: 200,
                    height: 5,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _isLoadedAndConnected
                            ? Container(
                                key: const ValueKey('loaded'),
                                color: successColor,
                              )
                            : LinearProgressIndicator(
                                key: const ValueKey('loading'),
                                backgroundColor: isDark
                                    ? Colors.white12
                                    : Colors.black12,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  primaryColor,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Row(
                      key: ValueKey<bool>(_isLoadedAndConnected),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isLoadedAndConnected) ...[
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF10B981),
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'Loaded and Connected',
                            style: TextStyle(
                              color: Color(0xFF10B981),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ] else ...[
                          // SizedBox(
                          //   width: 14,
                          //   height: 14,
                          //   child: CircularProgressIndicator(
                          //     strokeWidth: 2,
                          //     valueColor: AlwaysStoppedAnimation<Color>(
                          //       subtextColor,
                          //     ),
                          //   ),
                          // ),
                          const SizedBox(width: 8),
                          Text(
                            'Loading...',
                            style: TextStyle(
                              color: subtextColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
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
