import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Shared auth form fields for Sign In and Create Account using [Validation].
class AuthFormFields extends StatefulWidget {
  const AuthFormFields({
    super.key,
    required this.isLogin,
    this.onNameSaved,
    this.onPhoneSaved,
    this.onPasswordSaved,
    this.onForgotPasswordTap,
  });

  final bool isLogin;
  final FormFieldSetter<String>? onNameSaved;
  final FormFieldSetter<String>? onPhoneSaved;
  final FormFieldSetter<String>? onPasswordSaved;
  final VoidCallback? onForgotPasswordTap;

  @override
  State<AuthFormFields> createState() => _AuthFormFieldsState();
}

class _AuthFormFieldsState extends State<AuthFormFields> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        if (!widget.isLogin) ...[
          AppTextField(
            label: l10n.authFullNameLabel,
            hintText: l10n.authFullNameHint,
            prefixIconPath: AppAssets.personIcon,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            onSaved: widget.onNameSaved,
            validator: (value) => Validation.validateName(value, l10n: l10n),
          ),
          SizedBox(height: AppDimensions.spaceMd.h),
        ],
        AppTextField(
          label: l10n.authPhoneNumberLabel,
          hintText: l10n.authPhoneNumberHint,
          prefixIconPath: AppAssets.phoneIcon,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          onSaved: widget.onPhoneSaved,
          validator: (value) => Validation.validatePhone(value, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spaceMd.h),
        AppTextField(
          label: l10n.authPasswordLabel,
          hintText: widget.isLogin
              ? l10n.authPasswordSignInHint
              : l10n.authPasswordMinLengthHint,
          prefixIconPath: AppAssets.lockIcon,
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          suffixIconPath: AppAssets.eyeIcon,
          onSuffixTap: () =>
              setState(() => _obscurePassword = !_obscurePassword),
          labelAction: widget.isLogin && widget.onForgotPasswordTap != null
              ? GestureDetector(
                  onTap: widget.onForgotPasswordTap,
                  child: Text(
                    l10n.authForgotPassword,
                    style: AppTextStyles.linkSmall,
                  ),
                )
              : null,
          onSaved: widget.onPasswordSaved,
          validator: (value) => Validation.validatePassword(value, l10n: l10n),
        ),
      ],
    );
  }
}
