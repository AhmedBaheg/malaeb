import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../profile/presentation/manager/profile/profile_bloc.dart';

/// Circular profile avatar in the Home header showing the first two name initials.
class HomeProfileAvatar extends StatelessWidget {
  const HomeProfileAvatar({super.key, required this.onTap});

  final VoidCallback onTap;

  String _extractInitials(String fullName) {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => String.fromCharCode(part.runes.first).toUpperCase())
        .toList();
    if (parts.isEmpty) return '';
    final isRtlText = RegExp(r'[\u0600-\u06FF]').hasMatch(parts.first);
    return parts.join(isRtlText ? ' ' : '');
  }

  Widget _buildAvatarCircle(String initials) {
    final hasInitials = initials.isNotEmpty;
    return Material(
      color: AppColors.inputFill,
      shape: CircleBorder(
        side: BorderSide(
          color: hasInitials ? AppColors.primary : AppColors.inputBorder,
          width: hasInitials
              ? AppDimensions.profileAvatarBorderWidth
              : AppDimensions.inputBorderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: AppDimensions.backButtonSize.r,
          height: AppDimensions.backButtonSize.r,
          child: Center(
            child: hasInitials
                ? Text(
                    initials,
                    style: AppTextStyles.linkMedium.copyWith(height: 1.0),
                  )
                : SvgPicture.asset(
                    AppAssets.personIcon,
                    width: AppDimensions.buttonIconSize.r,
                    height: AppDimensions.buttonIconSize.r,
                  ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!getIt.isRegistered<ProfileBloc>()) {
      return _buildAvatarCircle('');
    }

    return BlocProvider<ProfileBloc>(
      create: (_) => getIt<ProfileBloc>()..add(const GetProfileEvent()),
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final fullName = state is ProfileSuccessState
              ? state.profile.user.name
              : '';
          return _buildAvatarCircle(_extractInitials(fullName));
        },
      ),
    );
  }
}
