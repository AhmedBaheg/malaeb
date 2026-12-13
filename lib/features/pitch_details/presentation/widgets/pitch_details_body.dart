import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/routing/routes.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/pitch_bloc.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_content.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_header.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_loading_shimmer.dart';

class PitchDetailsBody extends StatelessWidget {
  const PitchDetailsBody({super.key, required this.pitchId});

  final String pitchId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PitchBloc, PitchState>(
      builder: (context, state) {
        if (state is PitchSuccessState) {
          return PitchDetailsContent(pitch: state.pitch);
        }

        if (state is PitchFailureState) {
          return _buildFailureState(context, state);
        }

        return const Scaffold(
          backgroundColor: AppColors.lightBackground,
          body: SafeArea(
            bottom: false,
            child: PitchDetailsLoadingShimmer(),
          ),
        );
      },
    );
  }

  Widget _buildFailureState(
    BuildContext context,
    PitchFailureState state,
  ) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.screenHorizontalPadding.w),
          child: Column(
            children: [
              PitchDetailsHeader(
                title: AppLocalizations.of(context).pitchDetailsTitle,
                onBackTap: () => context.pop(),
                onChatTap: () => context.push(AppRoutes.chat),
              ),
              const Spacer(),
              Text(
                state.errorMessage,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppDimensions.spaceMd.h),
              IconButton(
                onPressed: () => context.read<PitchBloc>().add(
                      GetPitchEvent(pitchId: pitchId),
                    ),
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
