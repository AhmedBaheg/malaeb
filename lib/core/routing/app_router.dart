import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:malaeb/core/di/injection.dart';
import 'package:malaeb/features/auth/presentation/manager/auth_bloc.dart';
import 'package:malaeb/features/auth/presentation/views/create_account_view.dart';
import 'package:malaeb/features/auth/presentation/views/sign_in_view.dart';
import 'package:malaeb/features/chat/data/data_sources/local/mock_chat_local_data_source.dart';
import 'package:malaeb/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:malaeb/features/chat/domain/use_cases/get_chat_thread_use_case.dart';
import 'package:malaeb/features/chat/domain/use_cases/send_chat_message_use_case.dart';
import 'package:malaeb/features/chat/presentation/manager/chat_bloc.dart';
import 'package:malaeb/features/chat/presentation/manager/chat_event.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/pitch_bloc.dart';
import 'package:malaeb/features/pitch_details/presentation/views/pitch_details_view.dart';

import '../../features/chat/presentation/views/chat_view.dart';
import '../../features/home/presentation/manager/home_bloc/home_bloc.dart';
import '../../features/home/presentation/manager/home_bloc/home_event.dart';
import '../../features/home/presentation/manager/home_nav_cubit.dart';
import '../../features/home/presentation/manager/hot_offer_bloc/hot_offer_bloc.dart';
import '../../features/home/presentation/manager/hot_offer_bloc/hot_offer_event.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../../features/onboard/presentation/manager/onboard_bloc.dart';
import '../../features/onboard/presentation/views/onboard_view.dart';
import '../../features/profile/data/data_sources/local/mock_profile_local_data_source.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/use_cases/get_player_profile_use_case.dart';
import '../../features/profile/presentation/manager/profile_bloc.dart';
import '../../features/profile/presentation/manager/profile_event.dart';
import '../../features/profile/presentation/views/profile_view.dart';
import '../../features/splash/presentation/manager/splash_bloc.dart';
import '../../features/splash/presentation/manager/splash_event.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../widgets/pending_route_view.dart';
import 'routes.dart';

/// Centralized GoRouter configuration for the application.
abstract final class AppRouter {
  static AuthBloc _createAuthBloc() {
    return getIt<AuthBloc>();
  }

  static HomeBloc _createHomeBloc() {
    return getIt<HomeBloc>();
  }

  static HotOfferBloc _createHotOfferBloc() {
    return getIt<HotOfferBloc>();
  }

  static PitchBloc _createPitchDetailsBloc() {
    return getIt<PitchBloc>();
  }

  static final MockChatLocalDataSource _mockChatLocalDataSource =
      MockChatLocalDataSource();

  static ChatBloc _createChatBloc() {
    final repository = ChatRepositoryImpl(_mockChatLocalDataSource);
    return ChatBloc(
      getChatThread: GetChatThreadUseCase(repository),
      sendChatMessage: SendChatMessageUseCase(repository),
    );
  }

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => BlocProvider<SplashBloc>(
          create: (_) => _createSplashBloc()..add(const SplashStarted()),
          child: const SplashView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboard,
        builder: (context, state) => BlocProvider<OnboardBloc>(
          create: (_) => _createOnboardBloc(),
          child: const OnboardView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => BlocProvider<AuthBloc>(
          create: (_) => _createAuthBloc(),
          child: const CreateAccountView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => BlocProvider<AuthBloc>(
          create: (_) => _createAuthBloc(),
          child: const SignInView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<HomeNavCubit>(create: (_) => HomeNavCubit()),
            BlocProvider<HomeBloc>(
              create: (_) => _createHomeBloc()..add(const HomeStarted()),
            ),
            BlocProvider<HotOfferBloc>(
              create: (_) =>
                  _createHotOfferBloc()..add(const HotOffersStarted()),
            ),
            BlocProvider<ChatBloc>(
              create: (_) => _createChatBloc()..add(const ChatStarted()),
            ),
            BlocProvider<ProfileBloc>(
              create: (_) => _createProfileBloc()..add(const ProfileStarted()),
            ),
          ],
          child: const HomeView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const PendingRouteView(),
      ),
      GoRoute(
        path: '${AppRoutes.pitchDetails}/:pitchId',
        builder: (context, state) {
          final pitchId = state.pathParameters['pitchId']!;

          return PitchDetailsView(pitchId: pitchId);
        },
      ),
      GoRoute(
        path: AppRoutes.bookDeal,
        builder: (context, state) => const PendingRouteView(),
      ),
      GoRoute(
        path: AppRoutes.chat,
        builder: (context, state) => BlocProvider<ChatBloc>(
          create: (_) => _createChatBloc()..add(const ChatStarted()),
          child: const ChatView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => BlocProvider<ProfileBloc>(
          create: (_) => _createProfileBloc()..add(const ProfileStarted()),
          child: const ProfileView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.bookingCheckout,
        builder: (context, state) => const PendingRouteView(),
      ),
    ],
  );

  static OnboardBloc _createOnboardBloc() {
    return getIt<OnboardBloc>();
  }

  static ProfileBloc _createProfileBloc() {
    final repository = ProfileRepositoryImpl(
      const MockProfileLocalDataSource(),
    );
    return ProfileBloc(getPlayerProfile: GetPlayerProfileUseCase(repository));
  }

  static SplashBloc _createSplashBloc() {
    return getIt<SplashBloc>();
  }
}
