import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController? textEditingController;
  final String label, hint;
  final Widget? suffixIcon, prefixIcon;
  final bool obscureText, isEnabled;
  final List<TextInputFormatter>? textInputFormatters;
  final void Function(String)? onChanged;
  final double? fontSize;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.obscureText = false,
    this.isEnabled = true,
    this.suffixIcon,
    this.onChanged,
    this.textEditingController,
    this.prefixIcon,
    this.textInputFormatters,
    this.fontSize,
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
          style: TextStyle(color: white, fontSize: widget.fontSize),
          inputFormatters: widget.textInputFormatters,
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: EdgeInsets.only(
                      left: dimension16,
                      top: dimension4,
                    ),
                    child: widget.prefixIcon,
                  )
                : null,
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
