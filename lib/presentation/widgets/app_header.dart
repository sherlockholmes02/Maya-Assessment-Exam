import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class AppHeader extends StatelessWidget {
  final Widget? navigationWidget, titleWidget;
  const AppHeader({super.key, this.navigationWidget, this.titleWidget});

  @override
  Widget build(BuildContext context) {
    return // Header
    Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ?navigationWidget,
        Gap(dimension12),
        Expanded(child: titleWidget ?? SizedBox.shrink()),
        IconButton(
          onPressed: () {
            // TODO: Implement logout function here
          },
          icon: Icon(Icons.logout, color: gray),
        ),
      ],
    );
  }
}
