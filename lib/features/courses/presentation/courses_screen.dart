import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildTitleSection(),
                    const SizedBox(height: 14),
                    _campusCard(
                      context: context,
                      campusName: 'Bahawalpur Campuses',
                      tag: 'Main Campus',
                      courses: 22,
                      placement: '95+',
                      students: '3,000+',
                      trainers: '35+',
                      imagePath: 'assets/images/courses/Bahawalpur.webp',
                    ),
                    const SizedBox(height: 14),
                    _campusCard(
                      context: context,
                      campusName: 'Islamabad Campuses',
                      tag: 'New Campus',
                      courses: 16,
                      placement: '98+',
                      students: '2,000+',
                      trainers: '20+',
                      imagePath: 'assets/images/courses/Islamabad.webp',
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Spacer(),
          Column(
            children: [
              const Text(
                'The Computer Courses',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'BAHAWALPUR, ISLAMABAD',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange,
                ),
              ),
            ],
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Campus',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Choose a campus to explore available courses.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _campusCard({
    required BuildContext context,
    required String campusName,
    required String tag,
    required int courses,
    required String placement,
    required String students,
    required String trainers,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () => context.push('/campus-detail', extra: {
        'campusName': campusName,
        'tag': tag,
        'courses': courses,
        'placement': placement,
        'students': students,
        'trainers': trainers,
        'imagePath': imagePath,
      }),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              child: Image.asset(
                imagePath,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 160,
                    width: double.infinity,
                    color: AppColors.primary.withValues(alpha: 0.08),
                    child: const Icon(Icons.school, size: 56, color: AppColors.primary),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.apartment, size: 18, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          campusName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _miniStat(Icons.menu_book_outlined, '$courses+', 'Courses'),
                      const SizedBox(width: 16),
                      _miniStat(Icons.workspace_premium_outlined, placement, 'Placement'),
                      const SizedBox(width: 16),
                      _miniStat(Icons.people_outline, students, 'Students'),
                      const SizedBox(width: 16),
                      _miniStat(Icons.person_outline, trainers, 'Trainers'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => context.push('/campus-detail', extra: {
                        'campusName': campusName,
                        'tag': tag,
                        'courses': courses,
                        'placement': placement,
                        'students': students,
                        'trainers': trainers,
                        'imagePath': imagePath,
                      }),
                      icon: const Icon(Icons.arrow_forward, size: 18),
                      label: const Text('View Courses'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(IconData icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.primary),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 9, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
