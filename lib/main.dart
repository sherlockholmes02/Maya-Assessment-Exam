import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/routes/app_router.dart';
import 'package:maya_assessment_exam/core/themes/app_themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRouter appRouter = AppRouter();

    return MaterialApp.router(
      title: Strings.appName,
      theme: appTheme,
      routerConfig: appRouter.router,
    );
  }
}
