import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.nextPageBuilder,
    this.duration = const Duration(milliseconds: 2400),
  });

  final WidgetBuilder nextPageBuilder;
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _pulseController;
  late final AnimationController _progressController;

  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _pulseScale;
  late final Animation<double> _pulseOpacity;

  Timer? _navigationTimer;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: false);

    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _logoFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _textFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.38, 0.95, curve: Curves.easeOut),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.22),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.38, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _pulseScale = Tween<double>(begin: 0.95, end: 1.55).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeOutCubic,
      ),
    );

    _pulseOpacity = Tween<double>(begin: 0.42, end: 0.0).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeOut,
      ),
    );

    _introController.forward();
    _progressController.forward();

    _navigationTimer = Timer(widget.duration, _goHome);
  }

  void _goHome() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _navigationTimer?.cancel();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) =>
            widget.nextPageBuilder(context),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          final slide = Tween<Offset>(
            begin: const Offset(0, 0.035),
            end: Offset.zero,
          ).animate(curved);
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: slide,
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _introController.dispose();
    _pulseController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: GestureDetector(
        onTap: _goHome,
        behavior: HitTestBehavior.opaque,
        child: Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.navyDeep,
                  AppColors.navy,
                  AppColors.navyMedium,
                ],
              ),
            ),
            child: Stack(
              children: [
                // Subtle ambient glow corners
                Positioned(
                  top: -90,
                  right: -70,
                  child: Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightBlue.withAlpha(24),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -110,
                  left: -80,
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightBlue.withAlpha(18),
                    ),
                  ),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _AnimatedLogo(
                              logoFade: _logoFade,
                              logoScale: _logoScale,
                              pulseController: _pulseController,
                              pulseScale: _pulseScale,
                              pulseOpacity: _pulseOpacity,
                            ),
                            const SizedBox(height: 28),
                            FadeTransition(
                              opacity: _textFade,
                              child: SlideTransition(
                                position: _textSlide,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 28,
                                  ),
                                  child: Column(
                                    children: [
                                      const Text(
                                        AppConstants.appName,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontSize: 34,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 4.5,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        width: 48,
                                        height: 3,
                                        decoration: BoxDecoration(
                                          color: AppColors.lightBlue,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      const Text(
                                        AppConstants.appTagline,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.lightBlueSoft,
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: 0.3,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(flex: 2),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(48, 0, 48, 36),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedBuilder(
                              animation: _progressController,
                              builder: (context, _) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: _progressController.value,
                                    minHeight: 4,
                                    color: AppColors.lightBlue,
                                    backgroundColor:
                                        AppColors.white.withAlpha(36),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.lock_outline_rounded,
                                  size: 14,
                                  color: AppColors.lightBlueSoft.withAlpha(190),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Securing your session · Tap to skip',
                                  style: TextStyle(
                                    color:
                                        AppColors.lightBlueSoft.withAlpha(190),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedLogo extends StatelessWidget {
  const _AnimatedLogo({
    required this.logoFade,
    required this.logoScale,
    required this.pulseController,
    required this.pulseScale,
    required this.pulseOpacity,
  });

  final Animation<double> logoFade;
  final Animation<double> logoScale;
  final AnimationController pulseController;
  final Animation<double> pulseScale;
  final Animation<double> pulseOpacity;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 156,
      height: 156,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: pulseController,
            builder: (context, _) {
              return Transform.scale(
                scale: pulseScale.value,
                child: Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.lightBlue.withAlpha(
                        (pulseOpacity.value * 255).round().clamp(0, 255),
                      ),
                      width: 2.2,
                    ),
                  ),
                ),
              );
            },
          ),
          FadeTransition(
            opacity: logoFade,
            child: ScaleTransition(
              scale: logoScale,
              child: Container(
                width: 108,
                height: 108,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.navyDeep.withAlpha(190),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: AppColors.lightBlue.withAlpha(140),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.lightBlue.withAlpha(64),
                      blurRadius: 28,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.asset(
                    'assets/icon.png',
                    fit: BoxFit.cover,
                    semanticLabel: 'BREACHLY shield logo',
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.navy,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.shield_outlined,
                          size: 52,
                          color: AppColors.lightBlue,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
