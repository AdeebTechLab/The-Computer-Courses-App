import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class CampusDetailScreen extends StatefulWidget {
  final String campusName;
  final String tag;
  final int courses;
  final String placement;
  final String students;
  final String trainers;
  final String imagePath;
  final List<Map<String, String>> courseList;

  const CampusDetailScreen({
    super.key,
    required this.campusName,
    required this.tag,
    required this.courses,
    required this.placement,
    required this.students,
    required this.trainers,
    required this.imagePath,
    this.courseList = const [],
  });

  @override
  State<CampusDetailScreen> createState() => _CampusDetailScreenState();
}

class _CampusDetailScreenState extends State<CampusDetailScreen> {
  int _selectedTab = 0;
  late final List<String> _tabs;
  late final List<_CourseItem> _courses;

  @override
  void initState() {
    super.initState();
    _tabs = ['All Courses (${widget.courseList.length})'];
    _courses = widget.courseList
        .map((c) => _CourseItem(
              title: c['title'] ?? '',
              tools: c['tools'] ?? 'Computer Course',
              badges: [c['badge1'] ?? '', c['badge2'] ?? '', c['badge3'] ?? ''],
              imagePath: c['image'] ?? '',
            ))
        .toList();
  }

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
                    const SizedBox(height: 4),
                    _buildCampusImage(),
                    const SizedBox(height: 14),
                    _buildCampusInfo(),
                    const SizedBox(height: 14),
                    _buildStatsRow(),
                    const SizedBox(height: 16),
                    FilterTabBar(
                      tabs: _tabs,
                      selectedIndex: _selectedTab,
                      onTabChanged: (i) => setState(() => _selectedTab = i),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'All Courses (${_courses.length})',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    ..._courses.map(
                      (c) => _buildCourseCard(c),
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
          AnimatedBackButton(onTap: () => context.pop()),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildCampusImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        children: [
          Image.asset(
            widget.imagePath,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 180,
                width: double.infinity,
                color: AppColors.primary.withValues(alpha: 0.08),
                child: const Icon(Icons.school, size: 56, color: AppColors.primary),
              );
            },
          ),
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                widget.tag,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampusInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.school, size: 20, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                widget.campusName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            widget.campusName.contains('Bahawalpur')
                ? 'Our flagship campus in the heart of Bahawalpur, offering comprehensive IT training with state-of-the-art labs, expert instructors, and hands-on training programs.'
                : 'Our premium campus in the capital city, specializing in advanced IT courses like Graphic Design, Cloud Computing and more with industry-leading mentors.',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: StatBadge(
              icon: Icons.menu_book_outlined,
              value: '${widget.courses}+',
              label: 'Courses',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatBadge(
              icon: Icons.workspace_premium_outlined,
              value: widget.placement,
              label: 'Placement',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatBadge(
              icon: Icons.people_outline,
              value: widget.students,
              label: 'Students',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatBadge(
              icon: Icons.person_outline,
              value: widget.trainers,
              label: 'Trainers',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(_CourseItem course) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              course.imagePath,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 56,
                  height: 56,
                  color: AppColors.primary.withValues(alpha: 0.1),
                  child: const Icon(Icons.image, size: 26, color: AppColors.primary),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  course.tools,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    for (final badge in course.badges)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check_circle, size: 12, color: AppColors.primary),
                            const SizedBox(width: 3),
                            Text(
                              badge,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                _AnimatedLmsButton(
                  onTap: () {
                    final url = widget.campusName.contains('Bahawalpur')
                        ? 'https://the-computer-courses-web.vercel.app/bahawalpur.html'
                        : 'https://the-computer-courses-web.vercel.app/islamabad.html';
                    context.push(
                      '/webview',
                      extra: {
                        'url': url,
                        'title': course.title,
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseItem {
  final String title;
  final String tools;
  final List<String> badges;
  final String imagePath;

  const _CourseItem({
    required this.title,
    required this.tools,
    required this.badges,
    required this.imagePath,
  });
}

class _AnimatedLmsButton extends StatefulWidget {
  final VoidCallback onTap;
  const _AnimatedLmsButton({required this.onTap});

  @override
  State<_AnimatedLmsButton> createState() => _AnimatedLmsButtonState();
}

class _AnimatedLmsButtonState extends State<_AnimatedLmsButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Check Price on Website',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 6),
              Icon(Icons.arrow_forward, size: 14, color: AppColors.white),
            ],
          ),
        ),
      ),
    );
  }
}
