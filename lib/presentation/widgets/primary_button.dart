import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';

class PrimaryButton extends StatefulWidget {
  final void Function()? onChanged;
  final bool isLoading;
  const PrimaryButton({super.key, this.onChanged, this.isLoading = false});

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isLoading ? null : widget.onChanged,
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
          : Text(
              Strings.signIn,
              style: TextStyle(
                fontSize: dimension16,
                color: black,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}
