import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';

class AppPasswordTextField extends StatefulWidget {
  final TextEditingController? textEditingController;
  final String hint, label;
  final void Function(String)? onChanged;
  final bool isEnabled;

  const AppPasswordTextField({
    super.key,
    required this.hint,
    required this.label,
    this.isEnabled = true,
    this.textEditingController,
    this.onChanged,
  });

  @override
  State<AppPasswordTextField> createState() => _AppPasswordTextFieldState();
}

class _AppPasswordTextFieldState extends State<AppPasswordTextField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      textEditingController: widget.textEditingController,
      isEnabled: widget.isEnabled,
      hint: widget.hint,
      label: widget.label,
      obscureText: _obscurePassword,
      onChanged: widget.onChanged,
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword ? Icons.visibility_off : Icons.visibility,
          color: gray,
        ),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      ),
    );
  }
}
