import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_themes.dart';
import 'package:maya_assessment_exam/presentation/transaction_history_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Strings.appName,
      theme: appTheme,
      home: const TransactionHistory(),
    );
  }
}
