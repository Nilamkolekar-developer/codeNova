import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';

InputDecoration appInputDecoration({String? hint, IconData? icon}) {
  OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color, width: width),
  );

  return InputDecoration(
    hintText: hint,
    hintMaxLines: 3,
    hintStyle: TextStyles.body.copyWith(
      color: const Color(0xFF716A99),
      height: 1.4,
    ),
    prefixIcon: icon == null ? null : Icon(icon, color: AppColors.violet),
    errorStyle: TextStyles.small.copyWith(color: AppColors.error),
    errorMaxLines: 2,
    filled: true,
    fillColor: AppColors.field,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    enabledBorder: border(AppColors.fieldBorder, 1),
    focusedBorder: border(AppColors.violet, 2),
    errorBorder: border(AppColors.error, 1),
    focusedErrorBorder: border(AppColors.error, 2),
  );
}

/// Label above a form field.
class FieldLabel extends StatelessWidget {
  final String label;
  final Widget child;

  const FieldLabel({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TextStyles.bold),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final IconData? icon;
  final TextInputAction? textInputAction;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final int maxLines;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.icon,
    this.textInputAction,
    this.validator,
    this.keyboardType,
    this.autofillHints,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return FieldLabel(
      label: label,
      child: Semantics(
        label: label,
        child: TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          autofillHints: autofillHints,
          textInputAction: textInputAction,
          maxLines: maxLines,
          cursorColor: AppColors.violet,
          style: TextStyles.body.copyWith(color: AppColors.ink, height: 1.4),
          decoration: appInputDecoration(hint: hint, icon: icon),
        ),
      ),
    );
  }
}