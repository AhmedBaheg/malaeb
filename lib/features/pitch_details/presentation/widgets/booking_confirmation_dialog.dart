import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:malaeb/core/assets/app_assets.dart';
import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/routing/routes.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/core/widgets/app_primary_button.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/booking_confirmation_details.dart';

class BookingConfirmationDialog extends StatelessWidget {
  const BookingConfirmationDialog({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Dialog(
      backgroundColor: AppColors.lightBackground,
      surfaceTintColor: AppColors.lightBackground,
      elevation: AppDimensions.dialogShadowOffsetY,
      shadowColor: AppColors.dialogShadow,
      insetPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.dialogHorizontalInset.w,
        vertical: AppDimensions.spaceLg.h,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.dialogRadius.r),
        side: const BorderSide(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.dialogPadding.w,
          AppDimensions.dialogPadding.h,
          AppDimensions.dialogPadding.w,
          AppDimensions.spaceMd.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppDimensions.successBadgeSize.r,
              height: AppDimensions.successBadgeSize.r,
              decoration: const BoxDecoration(
                color: AppColors.successCircle,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.bookingSuccessCheck,
                width: AppDimensions.successCheckWidth.r,
                height: AppDimensions.successCheckHeight.r,
              ),
            ),
            SizedBox(height: AppDimensions.spaceSm.h),
            Text(
              l10n.bookingConfirmedTitle,
              style: AppTextStyles.bookingDialogTitle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spaceXxs.h),
            Text(
              l10n.bookingConfirmedSubtitle,
              style: AppTextStyles.bookingDialogSubtitle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spaceSm.h),
            const Divider(
              height: AppDimensions.inputBorderWidth,
              thickness: AppDimensions.inputBorderWidth,
              color: AppColors.inputBorder,
            ),
            SizedBox(height: AppDimensions.spaceSm.h),
            BookingConfirmationDetails(booking: booking),
            SizedBox(height: AppDimensions.spaceMd.h),
            AppPrimaryButton(
              label: l10n.bookingBackToHome,
              trailingIconPath: AppAssets.arrowRightIcon,
              onPressed: () => context.go(AppRoutes.home),
            ),
            SizedBox(height: AppDimensions.spaceSm.h),
            Text(
              l10n.bookingSavedFootnote,
              style: AppTextStyles.bookingFootnote,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
