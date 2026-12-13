import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malaeb/core/di/injection.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/booking/book_pitch_bloc.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/pitch_bloc.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_body.dart';

class PitchDetailsView extends StatelessWidget {
  const PitchDetailsView({
    super.key,
    required this.pitchId,
  });

  final String pitchId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<PitchBloc>()
            ..add(StartPitchPollingEvent(pitchId: pitchId)),
        ),
        BlocProvider(create: (_) => getIt<BookPitchBloc>()),
      ],
      child: PitchDetailsBody(pitchId: pitchId),
    );
  }
}
