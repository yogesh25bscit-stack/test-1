import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.badge,
    required this.title,
    required this.description,
    required this.icon,
    required this.highlights,
  });

  final String badge;
  final String title;
  final String description;
  final IconData icon;
  final List<String> highlights;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onFinished,
    required this.destinationBuilder,
  });

  final VoidCallback onFinished;
  final WidgetBuilder destinationBuilder;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      badge: 'WELCOME TO BREACHLY',
      title: 'Protect your data.\nKnow your rights.',
      description:
          'Your calm, easy-to-use companion for understanding data breaches, checking account safety, and taking control of your privacy.',
      icon: Icons.shield_outlined,
      highlights: [
        'Offline-first design',
        'No account required',
        'Clear guidance',
      ],
    ),
    _OnboardingSlide(
      badge: 'BREACH LOOKUP',
      title: 'Spot exposed emails\n& domains fast',
      description:
          'Check any email address or domain against breach records to see what data was affected and the exact step to take next.',
      icon: Icons.radar_rounded,
      highlights: [
        'Instant exposure report',
        'Severity ratings',
        'Searchable history',
      ],
    ),
    _OnboardingSlide(
      badge: 'PRIVACY FIRST',
      title: 'Test passwords\nstrictly on-device',
      description:
          'Measure password strength, entropy, and estimated crack time in real time. Nothing you type is ever saved or sent anywhere.',
      icon: Icons.password_rounded,
      highlights: [
        'Entropy & crack time',
        'Pattern warnings',
        'Zero password storage',
      ],
    ),
    _OnboardingSlide(
      badge: 'DEFENSE GUIDE',
      title: 'Build safer habits\nstep by step',
      description:
          'Follow an interactive security checklist, spot fake phishing alerts, and watch your Security Readiness score climb.',
      icon: Icons.verified_user_outlined,
      highlights: [
        'Interactive checklist',
        'Phishing awareness',
        'Live readiness score',
      ],
    ),
  ];

  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _navigated = false;

  bool get _isLastPage => _currentIndex == _slides.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isLastPage) {
      _completeAndNavigate();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  void _previousPage() {
    if (_currentIndex == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _completeAndNavigate() {
    if (_navigated || !mounted) return;
    _navigated = true;
    widget.onFinished();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 460),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (context, animation, secondaryAnimation) =>
            widget.destinationBuilder(context),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          final slide = Tween<Offset>(
            begin: const Offset(0.03, 0),
            end: Offset.zero,
          ).animate(curved);
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(position: slide, child: child),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final bottomSurface = isLight ? AppColors.white : AppColors.darkSurface;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: Column(
          children: [
            // Top Navy Visual Area
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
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
                child: SafeArea(
                  bottom: false,
                  child: Stack(
                    children: [
                      Positioned(
                        top: -70,
                        right: -60,
                        child: Container(
                          width: 210,
                          height: 210,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.lightBlue.withAlpha(24),
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          // Top Bar with step label + Skip button
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white.withAlpha(22),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: AppColors.lightBlue.withAlpha(90),
                                    ),
                                  ),
                                  child: Text(
                                    '${_currentIndex + 1} / ${_slides.length}',
                                    style: const TextStyle(
                                      color: AppColors.lightBlueSoft,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                AnimatedOpacity(
                                  opacity: _isLastPage ? 0.0 : 1.0,
                                  duration: const Duration(milliseconds: 200),
                                  child: IgnorePointer(
                                    ignoring: _isLastPage,
                                    child: TextButton(
                                      onPressed: _completeAndNavigate,
                                      child: const Text(
                                        'Skip',
                                        style: TextStyle(
                                          color: AppColors.lightBlueSoft,
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: _slides.length,
                              physics: const BouncingScrollPhysics(),
                              onPageChanged: (index) {
                                setState(() => _currentIndex = index);
                              },
                              itemBuilder: (context, index) {
                                final slide = _slides[index];
                                return _SlideHero(
                                  slide: slide,
                                  isWelcome: index == 0,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Clean Card Panel with Text, Indicators & Actions
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: bottomSurface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navyDeep.withAlpha(64),
                      blurRadius: 24,
                      offset: const Offset(0, -6),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: ResponsiveContainer(
                    maxWidth: 640,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                      child: Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 260),
                                transitionBuilder: (child, animation) {
                                  final slideAnim = Tween<Offset>(
                                    begin: const Offset(0.05, 0),
                                    end: Offset.zero,
                                  ).animate(animation);
                                  return FadeTransition(
                                    opacity: animation,
                                    child: SlideTransition(
                                      position: slideAnim,
                                      child: child,
                                    ),
                                  );
                                },
                                child: _SlideDetails(
                                  key: ValueKey(_currentIndex),
                                  slide: _slides[_currentIndex],
                                  isLight: isLight,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Page Indicator Dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(_slides.length, (index) {
                              final active = index == _currentIndex;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOutCubic,
                                width: active ? 28 : 8,
                                height: 8,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  color: active
                                      ? (isLight
                                          ? AppColors.navy
                                          : AppColors.lightBlue)
                                      : (isLight
                                          ? AppColors.lightBlueBorder
                                          : AppColors.darkBorder),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 20),
                          // Navigation Buttons (Back + Next / Get Started)
                          Row(
                            children: [
                              if (_currentIndex > 0) ...[
                                OutlinedButton(
                                  onPressed: _previousPage,
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(52, 52),
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_back_rounded,
                                    semanticLabel: 'Previous slide',
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ],
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: _nextPage,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: _isLastPage
                                        ? AppColors.lightBlue
                                        : (isLight
                                            ? AppColors.navy
                                            : AppColors.lightBlue),
                                    foregroundColor: _isLastPage
                                        ? AppColors.navyDeep
                                        : (isLight
                                            ? AppColors.white
                                            : AppColors.navyDeep),
                                    minimumSize: const Size.fromHeight(52),
                                  ),
                                  iconAlignment: IconAlignment.end,
                                  icon: Icon(
                                    _isLastPage
                                        ? Icons.shield_rounded
                                        : Icons.arrow_forward_rounded,
                                    size: 20,
                                  ),
                                  label: Text(
                                    _isLastPage ? 'Get Started' : 'Next',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideHero extends StatelessWidget {
  const _SlideHero({
    required this.slide,
    required this.isWelcome,
  });

  final _OnboardingSlide slide;
  final bool isWelcome;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 196,
            height: 196,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightBlue.withAlpha(20),
              border: Border.all(
                color: AppColors.lightBlue.withAlpha(56),
              ),
            ),
          ),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightBlue.withAlpha(32),
            ),
          ),
          Container(
            width: 108,
            height: 108,
            padding: EdgeInsets.all(isWelcome ? 8 : 0),
            decoration: BoxDecoration(
              color: AppColors.navyDeep.withAlpha(210),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: AppColors.lightBlue.withAlpha(155),
                width: 1.6,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.lightBlue.withAlpha(64),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: isWelcome
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/icon.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.shield_outlined,
                        size: 52,
                        color: AppColors.lightBlue,
                      ),
                    ),
                  )
                : Icon(
                    slide.icon,
                    size: 52,
                    color: AppColors.lightBlue,
                  ),
          ),
        ],
      ),
    );
  }
}

class _SlideDetails extends StatelessWidget {
  const _SlideDetails({
    super.key,
    required this.slide,
    required this.isLight,
  });

  final _OnboardingSlide slide;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: isLight
                ? AppColors.lightBlueSoft
                : AppColors.darkSurfaceElevated,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isLight
                  ? AppColors.lightBlueBorder
                  : AppColors.darkBorder,
            ),
          ),
          child: Text(
            slide.badge,
            style: TextStyle(
              color: isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          slide.title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(height: 1.18),
        ),
        const SizedBox(height: 12),
        Text(
          slide.description,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: slide.highlights
              .map(
                (item) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isLight
                        ? AppColors.iceSurface
                        : AppColors.darkSurfaceElevated,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 14,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        item,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
