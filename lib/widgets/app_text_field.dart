import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_colors/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 14,
    ),
    this.borderRadius = 12,
    this.borderWidth = 1.5,
    this.enabledBorderColor = AppColors.gold,
    this.focusedBorderColor = AppColors.gold,
    this.errorBorderColor = AppColors.red,
    this.focusedErrorBorderColor = AppColors.red,
    this.disabledBorderColor = AppColors.lightBlue,
    this.fillColor,
    this.filled = false,
    this.inputFormatters,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final bool obscureText;
  final bool enabled;
  final bool readOnly;

  final int? maxLines;
  final int? minLines;

  final String? hintText;
  final String? labelText;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final EdgeInsetsGeometry contentPadding;

  final double borderRadius;
  final double borderWidth;

  final Color enabledBorderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final Color focusedErrorBorderColor;
  final Color disabledBorderColor;

  final Color? fillColor;
  final bool filled;
  final List<TextInputFormatter>? inputFormatters;

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(color: color, width: borderWidth),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      enabled: enabled,
      readOnly: readOnly,
      maxLines: obscureText ? 1 : maxLines,
      minLines: minLines,
      cursorColor: AppColors.gold,
      keyboardAppearance: .dark,

      inputFormatters: inputFormatters,
      onTapOutside: (v) {
        FocusManager.instance.primaryFocus?.unfocus();
      },

      style: TextStyle(
        color: AppColors.lightBlue,
        fontSize: 16,
        fontWeight: .w500,
      ),

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.lightBlue,
          fontSize: 16,
          fontWeight: .w500,
        ),
        labelText: labelText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        contentPadding: contentPadding,
        filled: filled,
        fillColor: fillColor,

        enabledBorder: _border(enabledBorderColor),
        focusedBorder: _border(focusedBorderColor),
        errorBorder: _border(errorBorderColor),
        focusedErrorBorder: _border(focusedErrorBorderColor),
        disabledBorder: _border(disabledBorderColor),

        border: _border(enabledBorderColor),
      ),
    );
  }
}
