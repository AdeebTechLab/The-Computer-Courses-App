import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bannerController = PageController();
  int _currentBanner = 0;
  Timer? _bannerTimer;

  final _banners = const [
    {
      'title': 'The Computer Courses',
      'subtitle': 'BAHAWALPUR, ISLAMABAD',
      'description': 'From beginner to professional, 30+ courses, expert mentors, and two thriving campuses in Bahawalpur and Islamabad.',
      'icon': Icons.laptop_mac,
      'gradient': [Color(0xFF1E40AF), Color(0xFF2563EB)],
      'route': '/courses',
    },
    {
      'title': 'Explore Our Books',
      'subtitle': 'FREE DIGITAL LIBRARY',
      'description': 'Access 20+ professional books on Web Development, UI/UX, Marketing, Programming and more.',
      'icon': Icons.menu_book,
      'gradient': [Color(0xFF065F46), Color(0xFF10B981)],
      'route': '/books',
    },
    {
      'title': 'Our Campuses',
      'subtitle': 'BAHAWALPUR & ISLAMABAD',
      'description': 'Visit our state-of-the-art campuses with 5,000+ students, 50+ trainers and modern labs.',
      'icon': Icons.school,
      'gradient': [Color(0xFF7C2D12), Color(0xFFEA580C)],
      'route': '/courses',
    },
  ];

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_bannerController.hasClients) {
        final next = (_currentBanner + 1) % _banners.length;
        _bannerController.animateToPage(
          next,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildSearchBar(context),
              const SizedBox(height: 12),
              _buildStatsRow(),
              const SizedBox(height: 14),
              _buildBannerSlider(context),
              const SizedBox(height: 18),
              _buildRegistrationForm(context),
              const SizedBox(height: 14),
              _buildOurCampuses(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header ───────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Builder(
            builder: (ctx) => GestureDetector(
              onTap: () => Scaffold.of(ctx).openDrawer(),
              child: const Icon(Icons.menu, size: 24, color: AppColors.textPrimary),
            ),
          ),
          const Spacer(),
          // Center: logo + text
          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      'assets/images/logo.webp',
                      width: 28,
                      height: 28,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(Icons.school, color: AppColors.white, size: 16),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'The Computer Courses',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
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

  // ─── Search Bar ───────────────────────────────────────
  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search courses, books...',
          hintStyle: const TextStyle(color: AppColors.grey400, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: AppColors.grey400, size: 22),
          filled: true,
          fillColor: AppColors.grey100,
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ─── Stats Row ────────────────────────────────────────
  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _statBadge(icon: Icons.menu_book_outlined, value: '30+', label: 'Courses'),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _statBadge(icon: Icons.people_outline, value: '5,000+', label: 'Students'),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _statBadge(icon: Icons.apartment, value: '2+', label: 'Campuses'),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _statBadge(icon: Icons.person_outline, value: '50+', label: 'Trainers'),
          ),
        ],
      ),
    );
  }

  Widget _statBadge({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(height: 4),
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
            style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // ─── Banner Slider ────────────────────────────────────
  Widget _buildBannerSlider(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _currentBanner = i),
            itemBuilder: (context, index) {
              final b = _banners[index];
              final gradient = b['gradient'] as List<Color>;
              return GestureDetector(
                onTap: () => context.go(b['route'] as String),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              b['title'] as String,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              b['subtitle'] as String,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.orangeLight,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              b['description'] as String,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () => context.go(b['route'] as String),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.orange,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Explore', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                                  SizedBox(width: 4),
                                  Icon(Icons.arrow_forward, size: 13),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/logo.webp',
                          width: 80,
                          height: 80,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.laptop_mac, size: 40, color: Colors.white),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentBanner == i ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentBanner == i ? AppColors.primary : AppColors.grey300,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Registration Form ────────────────────────────────
  Widget _buildRegistrationForm(BuildContext context) {
    final registrations = [
      ('Student Registration', 'assets/images/registration/student.png', 'https://darkorchid-salmon-191482.hostingersite.com/register/student'),
      ('Internship Registration', 'assets/images/registration/internship.png', 'https://darkorchid-salmon-191482.hostingersite.com/register/internship'),
      ('Job Application', 'assets/images/registration/job.png', 'https://darkorchid-salmon-191482.hostingersite.com/register/job'),
      ('Teacher Registration', 'assets/images/registration/teacher.png', 'https://darkorchid-salmon-191482.hostingersite.com/register/teacher'),
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Registration Form',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            itemCount: registrations.length,
            itemBuilder: (context, index) {
              final r = registrations[index];
              return GestureDetector(
                onTap: () => context.push('/webview', extra: {'url': r.$3, 'title': r.$1}),
                child: Container(
                  width: 170,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.grey200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Container(
                          height: 110,
                          width: double.infinity,
                          color: AppColors.grey100,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Image.asset(
                              r.$2,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.person_add, size: 36, color: AppColors.primary);
                              },
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                        child: Text(
                          r.$1,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── Our Campuses ─────────────────────────────────────
  Widget _buildOurCampuses(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Our Campuses',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              ),
              GestureDetector(
                onTap: () => context.push('/campuses'),
                child: const Text(
                  'View All',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Two campus cards side by side
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _campusMiniCard(
                  context: context,
                  name: 'Bahawalpur',
                  tag: 'Main Campus',
                  image: 'assets/images/courses/Bahawalpur.webp',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _campusMiniCard(
                  context: context,
                  name: 'Islamabad',
                  tag: 'New Campus',
                  image: 'assets/images/courses/Islamabad.webp',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _campusMiniCard({
    required BuildContext context,
    required String name,
    required String tag,
    required String image,
  }) {
    return GestureDetector(
      onTap: () => context.push('/campus-detail', extra: {
        'campusName': name == 'Bahawalpur' ? 'Bahawalpur Campuses' : 'Islamabad Campuses',
        'tag': tag,
        'courses': name == 'Bahawalpur' ? 22 : 16,
        'placement': name == 'Bahawalpur' ? '95+' : '98+',
        'students': name == 'Bahawalpur' ? '3,000+' : '2,000+',
        'trainers': name == 'Bahawalpur' ? '35+' : '20+',
        'imagePath': image,
      }),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Stack(
                children: [
                  Image.asset(
                    image,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 100,
                        width: double.infinity,
                        color: AppColors.primary.withValues(alpha: 0.08),
                        child: const Icon(Icons.location_city, size: 36, color: AppColors.primary),
                      );
                    },
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
