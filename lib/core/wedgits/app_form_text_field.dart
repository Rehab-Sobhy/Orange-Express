import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theming/colors.dart';
import '../Theming/styles.dart';

class AppFormTextField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final double? borderRadius;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final int? maxLines;
  final TextStyle? inputStyle;
  final TextStyle? hintStyle;
  final bool? isObscureText;
  final String? hintText;
  final Color? backgroundColor;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final Function(String?) validator;
  final Function(String?) onChanged;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const AppFormTextField({
    super.key,
    this.contentPadding,
    this.borderRadius,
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
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        maxLines: maxLines ?? 1,
        onChanged: (value) => onChanged(value),
        inputFormatters: inputFormatters,
        keyboardType: keyboardType ?? TextInputType.text,
        decoration: InputDecoration(
          hintText: hintText,
          isDense: true,
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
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
        style: TextStyles.titleMediumDark(context),
        controller: controller,
        validator: (value) {
          return validator(value);
        },
      ),
    );
  }
}
