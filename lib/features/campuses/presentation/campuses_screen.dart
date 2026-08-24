import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class CampusesScreen extends StatelessWidget {
  const CampusesScreen({super.key});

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildTitleSection(),
                    const SizedBox(height: 14),
                    _campusCard(
                      context: context,
                      title: 'Bahawalpur Campuses',
                      address:
                          'Near Multan Bypass, opposite Chungi No 9, Madina, A to Z Mark, 2nd Street Ind, Adobe Technology Lab, Bahawalpur 63100',
                      phone: '032-30972453',
                      email: 'bahawalpur@tcc.edu.pk',
                      hours: '9:00 AM - 6:00 PM',
                      students: '3,000+',
                      courses: '22+',
                      campusName: 'Bahawalpur Campuses',
                      tag: 'Main Campus',
                      placement: '95+',
                      trainers: '35+',
                      imagePath: 'assets/images/courses/Bahawalpur.webp',
                    ),
                    const SizedBox(height: 14),
                    _campusCard(
                      context: context,
                      title: 'Islamabad Campuses',
                      address: 'Lana 7 Ghora Sariar Road, Islamabad',
                      phone: '032-30972453',
                      email: 'islamabad@tcc.edu.pk',
                      hours: '9:00 AM - 6:00 PM',
                      students: '2,000+',
                      courses: '16+',
                      campusName: 'Islamabad Campuses',
                      tag: 'New Campus',
                      placement: '98+',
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

  Widget _buildTitleSection() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Visit Our Campuses',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Two state-of-the-art campuses equipped with modern labs and facilities.',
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
    required String title,
    required String address,
    required String phone,
    required String email,
    required String hours,
    required String students,
    required String courses,
    required String campusName,
    required String tag,
    required String placement,
    required String trainers,
    required String imagePath,
  }) {
    return Container(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.apartment, size: 18, color: AppColors.primary),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.location_on_outlined, size: 15, color: AppColors.grey400),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  address,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      children: [
                        _miniStat(Icons.people_outline, students, 'Students'),
                        const SizedBox(height: 6),
                        _miniStat(Icons.menu_book_outlined, courses, 'Courses'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _contactChip(Icons.call, phone),
                    const SizedBox(width: 10),
                    _contactChip(Icons.email_outlined, email),
                    const SizedBox(width: 10),
                    _contactChip(Icons.access_time, hours),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/campus-detail', extra: {
                      'campusName': campusName,
                      'tag': tag,
                      'courses': int.tryParse(courses.replaceAll('+', '')) ?? 0,
                      'placement': placement,
                      'students': students,
                      'trainers': trainers,
                      'imagePath': imagePath,
                    }),
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('View Campus Details'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniStat(IconData icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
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

  Widget _contactChip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.primary),
        const SizedBox(width: 3),
        Text(
          text,
          style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
