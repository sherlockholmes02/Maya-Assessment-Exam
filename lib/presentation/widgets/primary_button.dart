import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class PrimaryButton extends StatefulWidget {
  final void Function()? onPressed;
  final bool isLoading;
  final String text;
  final IconData? leadingIcon;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.leadingIcon,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isLoading ? null : widget.onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColorAccent,
        disabledBackgroundColor: primaryColorAccent,
        padding: const EdgeInsets.symmetric(vertical: dimension16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(dimension16),
        ),
      ),
      child: widget.isLoading
          ? SizedBox(
              height: dimension16,
              width: dimension16,
              child: CircularProgressIndicator(color: white),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.leadingIcon != null)
                  Icon(widget.leadingIcon, color: black),
                Gap(dimension8),
                Text(
                  widget.text,
                  style: TextStyle(
                    fontSize: dimension16,
                    color: black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
    );
  }
}
