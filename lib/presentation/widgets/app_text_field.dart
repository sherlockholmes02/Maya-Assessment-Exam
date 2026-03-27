import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController? textEditingController;
  final String label, hint;
  final Widget? suffixIcon;
  final bool obscureText, isEnabled;
  final void Function(String)? onChanged;

  const AppTextField({
    super.key,
    required this.hint,
    required this.label,
    this.obscureText = false,
    this.isEnabled = true,
    this.suffixIcon,
    this.onChanged,
    this.textEditingController,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            widget.label,
            style: TextStyle(
              color: white,
              fontSize: dimension14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Gap(dimension8),
        TextField(
          enabled: widget.isEnabled,
          controller: widget.textEditingController,
          cursorColor: white,
          obscureText: widget.obscureText,
          style: TextStyle(color: white),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(color: gray),
            filled: true,
            fillColor: textfieldBackground,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: dimension16,
              vertical: dimension14,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(dimension14),
              borderSide: BorderSide(
                color: primaryColorAccent,
                width: dimension2,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(dimension14),
              borderSide: BorderSide.none,
            ),
            suffixIcon: widget.suffixIcon,
          ),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
