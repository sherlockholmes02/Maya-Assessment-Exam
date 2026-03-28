import 'package:flutter/widgets.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class EncircledIcon extends StatelessWidget {
  final Color backgroundColor, iconColor;
  final IconData icon;
  const EncircledIcon({
    super.key,
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: dimension80,
      height: dimension80,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(icon, color: iconColor, size: dimension40),
    );
  }
}
