import 'package:flutter/material.dart';
import 'core/core.dart';
import 'router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  runApp(const TheComputerCoursesApp());
}

class TheComputerCoursesApp extends StatelessWidget {
  const TheComputerCoursesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'The Computer Courses',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
