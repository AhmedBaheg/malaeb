import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';

class BookingConfirmationDetails extends StatelessWidget {
  const BookingConfirmationDetails({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final amount = booking.amountDue.round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.bookingSummaryLabel, style: AppTextStyles.bookingSummaryLabel),
        SizedBox(height: AppDimensions.spaceXxs.h),
        Text(booking.pitchName, style: AppTextStyles.bookingVenueName),
        SizedBox(height: AppDimensions.spaceXxs.h),
        Text(
          _formatWhen(context),
          style: AppTextStyles.bookingDateTime,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        const Divider(
          height: AppDimensions.inputBorderWidth,
          thickness: AppDimensions.inputBorderWidth,
          color: AppColors.inputBorder,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        _detailRow(
          label: l10n.bookingIdLabel,
          value: booking.bookingId,
          valueStyle: AppTextStyles.bookingMetaValue,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        _detailRow(
          label: l10n.bookingAmountDueLabel,
          value: l10n.bookingConfirmedAmount(amount),
          valueStyle: AppTextStyles.bookingAmountValue,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        _detailRow(
          label: l10n.bookingPaymentLabel,
          value: _paymentLabel(l10n),
          valueStyle: AppTextStyles.bookingPaymentValue,
        ),
      ],
    );
  }

  String _formatWhen(BuildContext context) {
    final parsed = DateTime.tryParse(booking.date);
    final time = booking.slotTime;
    if (parsed == null) {
      return time.isEmpty ? booking.date : '${booking.date} • $time';
    }
    final dateLabel = MaterialLocalizations.of(context).formatMediumDate(parsed);
    return time.isEmpty ? dateLabel : '$dateLabel • $time';
  }

  String _paymentLabel(AppLocalizations l10n) {
    final method = booking.paymentMethod.toLowerCase();
    if (method.contains('cash')) return l10n.bookingCashAtVenue;
    return booking.paymentMethod;
  }

  Widget _detailRow({
    required String label,
    required String value,
    required TextStyle valueStyle,
  }) {
    return Row(
      children: [
        Text(label, style: AppTextStyles.bookingMetaLabel),
        SizedBox(width: AppDimensions.spaceSm.w),
        Expanded(
          child: Text(
            value,
            style: valueStyle,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
