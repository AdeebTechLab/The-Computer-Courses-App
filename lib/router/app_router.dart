import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/welcome/presentation/welcome_screen.dart';
import '../features/welcome/presentation/onboarding_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/books/presentation/books_screen.dart';
import '../features/campuses/presentation/campuses_screen.dart';
import '../features/campuses/presentation/campus_detail_screen.dart';
import '../features/contact/presentation/contact_us_screen.dart';
import '../features/about/presentation/about_us_screen.dart';
import '../features/courses/presentation/courses_screen.dart';
import '../features/webview/presentation/webview_screen.dart';
import '../core/data/campus_data.dart';
import '../core/services/hive_service.dart';
import '../app_scaffold.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

CustomTransitionPage<void> _fadeTransition(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        child: child,
      );
    },
  );
}

CustomTransitionPage<void> _slideTransition(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(begin: const Offset(0.3, 0.0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: HiveService.isOnboardingComplete ? '/home' : '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _fadeTransition(context, state, const WelcomeScreen()),
    ),
    GoRoute(
      path: '/onboarding',
      pageBuilder: (context, state) => _fadeTransition(context, state, const OnboardingScreen()),
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => AppScaffold(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => _fadeTransition(context, state, const HomeScreen()),
        ),
        GoRoute(
          path: '/books',
          pageBuilder: (context, state) => _fadeTransition(context, state, const BooksScreen()),
        ),
        GoRoute(
          path: '/courses',
          pageBuilder: (context, state) => _fadeTransition(context, state, const CoursesScreen()),
        ),
        GoRoute(
          path: '/contact-tab',
          pageBuilder: (context, state) => _fadeTransition(context, state, const ContactUsScreen()),
        ),
      ],
    ),
    GoRoute(
      path: '/campuses',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _slideTransition(context, state, const CampusesScreen()),
    ),
    GoRoute(
      path: '/campus-detail',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        final campusName = extra['campusName'] ?? 'Campus';
        final courseList = campusName.contains('Bahawalpur')
            ? CampusData.bahawalpurCourses
            : CampusData.islamabadCourses;
        return _slideTransition(
          context,
          state,
          CampusDetailScreen(
            campusName: campusName,
            tag: extra['tag'] ?? '',
            courses: extra['courses'] ?? 0,
            placement: extra['placement'] ?? '0',
            students: extra['students'] ?? '0',
            trainers: extra['trainers'] ?? '0',
            imagePath: extra['imagePath'] ?? '',
            courseList: courseList,
          ),
        );
      },
    ),
    GoRoute(
      path: '/contact',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _slideTransition(context, state, const ContactUsScreen()),
    ),
    GoRoute(
      path: '/about',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _slideTransition(context, state, const AboutUsScreen()),
    ),
    GoRoute(
      path: '/webview',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return _slideTransition(
          context,
          state,
          WebViewScreen(
            url: extra['url'] ?? '',
            title: extra['title'] ?? '',
          ),
        );
      },
    ),
  ],
);
