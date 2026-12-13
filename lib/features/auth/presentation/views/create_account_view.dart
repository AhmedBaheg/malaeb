import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../manager/auth_bloc.dart';
import '../manager/auth_event.dart';
import '../manager/auth_state.dart';
import '../widgets/auth_failure_message.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_form_fields.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_heading_section.dart';

/// Registration screen matching the Malaeb Create Account design.
class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  final _formKey = GlobalKey<FormState>();
  String _fullName = '';
  String _phoneNumber = '';
  String _password = '';

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      context.read<AuthBloc>().add(
        AuthCreateAccountSubmitted(
          fullName: _fullName,
          phoneNumber: _phoneNumber,
          password: _password,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccessState) {
          context.go(AppRoutes.home);
          AppSnackBar.showSuccess(
            context,
            'Registration successful. Welcome, ${state.userEntity.fullName}!',
          );
        } else if (state is AuthFailureState) {
          AppSnackBar.showError(
            context,
            localizeAuthFailure(l10n, state.errorMessage),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.lightBackground,
          body: SafeArea(
            minimum: EdgeInsets.symmetric(
              vertical: AppDimensions.screenVerticalPadding.h,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenHorizontalPadding.w,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AuthHeader(
                              brandTitle: l10n.appName,
                              onBackPressed: () => context.pop(),
                            ),
                            SizedBox(height: AppDimensions.spaceXl.h),
                            AuthHeadingSection(
                              title: l10n.authCreateAccountTitle,
                              subtitle: l10n.authCreateAccountSubtitle,
                            ),
                            SizedBox(height: AppDimensions.spaceXl.h),
                            AuthFormFields(
                              isLogin: false,
                              onNameSaved: (value) =>
                                  _fullName = (value ?? '').trim(),
                              onPhoneSaved: (value) =>
                                  _phoneNumber = (value ?? '').trim(),
                              onPasswordSaved: (value) =>
                                  _password = value ?? '',
                            ),
                            SizedBox(height: AppDimensions.spaceLg.h),
                            AppPrimaryButton(
                              label: l10n.authCreateAccountButton,
                              isLoading: state is AuthLoadingState,
                              onPressed: _onSubmit,
                            ),
                          ],
                        ),
                        AuthFooterLink(
                          promptText: l10n.authAlreadyHaveAccount,
                          actionText: l10n.authSignInButton,
                          onActionTap: () =>
                              context.pushReplacement(AppRoutes.login),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
