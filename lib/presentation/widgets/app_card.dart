import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  const AppCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(dimension20),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(dimension16),
      ),
      child: child,
    );
  }
}
