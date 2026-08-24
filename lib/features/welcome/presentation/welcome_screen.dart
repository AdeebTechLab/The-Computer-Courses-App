import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  final _slides = const [
    _Slide(
      title: 'Welcome to',
      subtitle: 'The Computer Courses',
      location: 'BAHAWALPUR, ISLAMABAD',
    ),
    _Slide(
      title: 'Learn From',
      subtitle: 'Expert Trainers',
      location: 'Hands-on Experience',
    ),
    _Slide(
      title: 'Get Certified',
      subtitle: 'Industry Recognized',
      location: 'Career Ready',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            // ── Logo ──
            Image.asset(
              'assets/images/logo.webp',
              width: 180,
              height: 180,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.laptop_mac,
                    size: 80,
                    color: AppColors.primary,
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            // ── Carousel text ──
            SizedBox(
              height: 120,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, i) {
                  final s = _slides[i];
                  return Column(
                    children: [
                      Text(
                        s.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        s.subtitle,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        s.location,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            // ── Dots ──
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _currentPage ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _currentPage
                        ? AppColors.primary
                        : AppColors.grey300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const Spacer(flex: 5),
            // ── Buttons ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  CustomButton(
                    label: 'Get Started',
                    icon: Icons.arrow_forward,
                    expanded: true,
                    onPressed: () => context.go('/home'),
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    label: 'Explore Courses',
                    icon: Icons.school_outlined,
                    expanded: true,
                    variant: ButtonVariant.outlined,
                    onPressed: () => context.go('/onboarding'),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}

class _Slide {
  final String title;
  final String subtitle;
  final String location;

  const _Slide({
    required this.title,
    required this.subtitle,
    required this.location,
  });
}
