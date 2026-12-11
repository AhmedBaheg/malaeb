import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Reusable labeled form input field matching the MALAEB design system.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.prefixIconPath,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.validator,
    this.onSaved,
    this.onChanged,
    this.labelAction,
    this.suffixIconPath,
    this.onSuffixTap,
  });

  final String label;
  final String hintText;
  final String prefixIconPath;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final String? Function(String?)? validator;
  final FormFieldSetter<String>? onSaved;
  final ValueChanged<String>? onChanged;
  final Widget? labelAction;
  final String? suffixIconPath;
  final VoidCallback? onSuffixTap;

  OutlineInputBorder _border(Color color, [double width = 1.0]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.inputLabel),
            ?labelAction,
          ],
        ),
        SizedBox(height: AppDimensions.spaceXxs.h),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          validator: validator,
          onSaved: onSaved,
          onChanged: onChanged,
          style: AppTextStyles.inputText,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.inputFill,
            hintText: hintText,
            hintStyle: AppTextStyles.inputHint,
            isDense: true,
            constraints: BoxConstraints(minHeight: AppDimensions.inputHeight.h),
            contentPadding: EdgeInsets.symmetric(
              vertical: AppDimensions.inputVerticalPadding.h,
              horizontal: AppDimensions.inputHorizontalPadding.w,
            ),
            prefixIcon: Padding(
              padding: EdgeInsetsDirectional.only(
                start: AppDimensions.inputHorizontalPadding.w,
                end: AppDimensions.spaceSm.w,
              ),
              child: SvgPicture.asset(
                prefixIconPath,
                width: AppDimensions.inputIconSize.r,
                height: AppDimensions.inputIconSize.r,
              ),
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: AppDimensions.inputIconSize.r,
              minHeight: AppDimensions.inputIconSize.r,
            ),
            suffixIcon: suffixIconPath == null
                ? null
                : IconButton(
                    onPressed: onSuffixTap,
                    icon: SvgPicture.asset(
                      suffixIconPath!,
                      width: AppDimensions.inputIconSize.r,
                      height: AppDimensions.inputIconSize.r,
                      colorFilter: obscureText
                          ? null
                          : const ColorFilter.mode(
                              AppColors.primary,
                              BlendMode.srcIn,
                            ),
                    ),
                  ),
            border: _border(AppColors.inputBorder),
            enabledBorder: _border(AppColors.inputBorder),
            focusedBorder: _border(AppColors.primary, 1.5),
            errorBorder: _border(AppColors.error),
            focusedErrorBorder: _border(AppColors.error, 1.5),
          ),
        ),
      ],
    );
  }
}
