import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/pitch_details_bloc.dart';
import '../manager/pitch_details_event.dart';
import '../manager/pitch_details_state.dart';
import '../widgets/pitch_booking_bottom_bar.dart';
import '../widgets/pitch_cash_payment_card.dart';
import '../widgets/pitch_date_picker_section.dart';
import '../widgets/pitch_details_header.dart';
import '../widgets/pitch_details_loading_shimmer.dart';
import '../widgets/pitch_photos_gallery.dart';
import '../widgets/pitch_time_slots_section.dart';
import '../widgets/pitch_title_location_section.dart';

/// Pitch Details screen displaying photo gallery, schedule picker, and booking bar.
class PitchDetailsView extends StatelessWidget {
  const PitchDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<PitchDetailsBloc, PitchDetailsState>(
          builder: (context, state) {
            if (state is PitchDetailsLoading || state is PitchDetailsInitial) {
              return const PitchDetailsLoadingShimmer();
            }
            if (state is PitchDetailsError) {
              return Center(child: Text(state.message));
            }
            final loaded = state as PitchDetailsLoaded;
            final details = loaded.details;
            final categoryLabel = details.isOutdoor
                ? l10n.homeOutdoorTag
                : l10n.homeIndoorTag;
            final schedule = loaded.selectedSchedule;
            final slot = loaded.selectedSlot;

            return Column(
              children: [
                PitchDetailsHeader(
                  title: l10n.pitchDetailsTitle,
                  onBackTap: () => context.pop(),
                  onChatTap: () => context.push(AppRoutes.chat),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(
                      AppDimensions.screenHorizontalPadding.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PitchPhotosGallery(
                          images: details.galleryImages,
                          selectedIndex: loaded.selectedPhotoIndex,
                          badgeLabel: '$categoryLabel • ${details.sizeLabel}',
                          onPhotoSelected: (index) => context
                              .read<PitchDetailsBloc>()
                              .add(PitchDetailsPhotoSelected(index)),
                        ),
                        SizedBox(height: AppDimensions.spaceLg.h),
                        PitchTitleLocationSection(
                          name: details.name,
                          pricePerHour: details.pricePerHour,
                          fullAddress: details.fullAddress,
                        ),
                        SizedBox(height: AppDimensions.spaceLg.h),
                        PitchDatePickerSection(
                          schedules: details.schedules,
                          selectedIndex: loaded.selectedDateIndex,
                          onDateSelected: (index) => context
                              .read<PitchDetailsBloc>()
                              .add(PitchDetailsDateSelected(index)),
                        ),
                        SizedBox(height: AppDimensions.spaceLg.h),
                        PitchTimeSlotsSection(
                          schedule: schedule,
                          selectedSlotIndex: loaded.selectedSlotIndex,
                          onSlotSelected: (index) => context
                              .read<PitchDetailsBloc>()
                              .add(PitchDetailsSlotSelected(index)),
                        ),
                        SizedBox(height: AppDimensions.spaceLg.h),
                        PitchCashPaymentCard(
                          pricePerHour: details.pricePerHour,
                        ),
                      ],
                    ),
                  ),
                ),
                PitchBookingBottomBar(
                  selectedDateTimeLabel:
                      '${schedule.dayLabel}, ${schedule.dateLabel} • ${slot.timeLabel}',
                  pricePerHour: details.pricePerHour,
                  paymentMethod: details.paymentMethod,
                  onBookTap: () => context.push(AppRoutes.bookingCheckout),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
