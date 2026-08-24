import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _buildAboutSection(),
                    const SizedBox(height: 24),
                    _buildWhyChooseSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          AnimatedBackButton(onTap: () => context.pop()),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About us',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Empowering Your Digital Future',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'At The Computer Courses, we are committed to providing high-quality, industry-focused IT education. '
            'Our mission is to empower students with practical, job-ready skills through comprehensive and '
            'internationally recognized training to help them build successful digital careers.\n\n'
            'With campuses in Bahawalpur and Islamabad, we offer a wide range of courses designed for beginners, '
            'intermediate learners, and working professionals. Our experienced instructors, hands-on projects, '
            'and career-focused learning environment ensure every student gains real-world experience.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyChooseSection() {
    final features = [
      (Icons.school_outlined, 'Expert Instructors',
          'Learn from certified IT professionals with 10+ years of real-world experience in top tech companies.'),
      (Icons.build_outlined, 'Hand on Projects',
          'Build real-world projects and portfolio-ready work that impresses employers and clients alike.'),
      (Icons.card_membership_outlined, 'Certified Programs',
          'Our career support team helps you land jobs with resume building & interview prep.'),
      (Icons.work_outline, 'Job Placement',
          'Learn from industry professionals with 10+ years of real-world experience in top tech companies.'),
      (Icons.schedule_outlined, 'Flexible Schedule',
          'Morning, evening & weekend batches available. Study at your own pace and comfort.'),
      (Icons.payments_outlined, 'Affordable Fees',
          'Premium education at budget-friendly rates. Special discounts & scholarships available.'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Why Choose us?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "We don't just teach technology — we create future leaders in the digital world.",
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.95,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              final f = features[index];
              return FeatureCard(
                icon: f.$1,
                title: f.$2,
                description: f.$3,
              );
            },
          ),
        ],
      ),
    );
  }
}
