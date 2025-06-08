import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theming/colors.dart';
import '../Theming/styles.dart';

class AppFormTextField extends StatelessWidget {
  final TextInputAction? textInputAction;
  final EdgeInsetsGeometry? contentPadding;
  final double? borderRadius;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final int? maxLines;
  final TextStyle? inputStyle;
  final TextStyle? hintStyle;
  final bool? isObscureText;
  final String? hintText;
  final InputBorder? disabelBorder;
  final Color? backgroundColor;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final Function(String?) validator;
  final Function(String?) onChanged;
  final Function(String?) onSubmit;

  final TextInputType? keyboardType;
  final bool? enabled;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focus;

  const AppFormTextField({
    super.key,
    this.contentPadding,
    this.disabelBorder,
    this.borderRadius,
    this.enabled,
    this.focusedBorder,
    this.enabledBorder,
    this.inputStyle,
    this.hintStyle,
    this.isObscureText,
    this.suffixIcon,
    required this.hintText,
    this.backgroundColor,
    this.controller,
    required this.validator,
    this.keyboardType,
    this.inputFormatters,
    required this.onChanged,
    this.maxLines,
    this.focus,
    required this.onSubmit,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onFieldSubmitted: (value) => onSubmit(value),
      focusNode: focus,
      enabled: enabled ?? true,
      maxLines: maxLines ?? 1,
      onChanged: (value) => onChanged(value),
      inputFormatters: inputFormatters,
      keyboardType: keyboardType ?? TextInputType.text,
      decoration: InputDecoration(
        disabledBorder: disabelBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? 8,
                ),
                borderSide: const BorderSide(
                  color: ColorManager.lightGrey,
                  width: 1.5,
                )),
        border: InputBorder.none,
        hintText: hintText,
        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(horizontal: 4.w, vertical: 16.h),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
                borderSide: const BorderSide(
                    color: ColorManager.subTitleColor, width: 1.5),
                borderRadius: BorderRadius.circular(borderRadius ?? 8)),
        enabledBorder: enabledBorder ??
            OutlineInputBorder(
                borderSide: const BorderSide(
                    color: ColorManager.subTitleColor, width: 1.0),
                borderRadius: BorderRadius.circular(borderRadius ?? 8)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8),
            borderSide: const BorderSide(color: Colors.red, width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8),
            borderSide: const BorderSide(color: Colors.red, width: 1.5)),
        filled: true,
        fillColor: backgroundColor ?? ColorManager.moreLightGrey,
        hintStyle: hintStyle ?? TextStyles.titleMediumDark(context),
        suffixIcon: suffixIcon,
      ),
      obscureText: isObscureText ?? false,
      style: inputStyle ?? TextStyles.titleMediumDark(context),
      controller: controller,
      validator: (value) {
        return validator(value);
      },
    );
  }
}
