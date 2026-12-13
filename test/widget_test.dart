import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:malaeb/core/di/injection.config.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/core/routing/app_router.dart';
import 'package:malaeb/core/routing/routes.dart';
import 'package:malaeb/core/utils/validation.dart';
import 'package:malaeb/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart';
import 'package:malaeb/features/auth/domain/use_cases/create_account_use_case.dart';
import 'package:malaeb/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:malaeb/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:malaeb/features/auth/presentation/manager/auth_bloc.dart';
import 'package:malaeb/features/auth/presentation/manager/auth_event.dart';
import 'package:malaeb/features/auth/presentation/manager/auth_state.dart';
import 'package:malaeb/features/chat/data/data_sources/local/mock_chat_local_data_source.dart';
import 'package:malaeb/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:malaeb/features/chat/domain/use_cases/get_chat_thread_use_case.dart';
import 'package:malaeb/features/chat/domain/use_cases/send_chat_message_use_case.dart';
import 'package:malaeb/features/chat/presentation/manager/chat_bloc.dart';
import 'package:malaeb/features/chat/presentation/manager/chat_event.dart';
import 'package:malaeb/features/chat/presentation/manager/chat_state.dart';
import 'package:malaeb/core/assets/app_assets.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/home/data/data_sources/remote/api_home_remote_data_source.dart';
import 'package:malaeb/features/home/data/models/category_pitches_model.dart';
import 'package:malaeb/features/home/data/models/hot_offer_model.dart';
import 'package:malaeb/features/home/data/models/pitch_model.dart';
import 'package:malaeb/features/home/data/repo/home_repo_impl.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/use_cases/get_feature_offer_use_case.dart';
import 'package:malaeb/features/home/domain/use_cases/get_pitches_use_case.dart';
import 'package:malaeb/features/home/presentation/manager/home_bloc/home_bloc.dart';
import 'package:malaeb/features/home/presentation/manager/home_bloc/home_event.dart';
import 'package:malaeb/features/home/presentation/manager/home_bloc/home_state.dart';
import 'package:malaeb/features/home/presentation/manager/home_nav_cubit.dart';
import 'package:malaeb/features/home/presentation/manager/hot_offer_bloc/hot_offer_bloc.dart';
import 'package:malaeb/features/home/presentation/manager/hot_offer_bloc/hot_offer_event.dart';
import 'package:malaeb/features/home/presentation/manager/hot_offer_bloc/hot_offer_state.dart';
import 'package:malaeb/features/home/presentation/widgets/home_loading_shimmer.dart';
import 'package:malaeb/features/home/presentation/widgets/hot_offer_card.dart';
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source.dart';
import 'package:malaeb/features/pitch_details/data/models/pitch_model.dart' as details;
import 'package:malaeb/features/pitch_details/data/models/pitch_location_model.dart' as details_loc;
import 'package:malaeb/features/pitch_details/data/models/pitch_schedule_model.dart' as details_sched;
import 'package:malaeb/features/pitch_details/data/models/pitch_slot_model.dart' as details_slot;
import 'package:malaeb/features/pitch_details/data/repo/pitch_repo_impl.dart';
import 'package:malaeb/features/pitch_details/domain/use_cases/get_pitch_details_use_case.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/pitch_bloc.dart';
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source.dart';
import 'package:malaeb/features/onboard/data/repositories/onboard_repository_impl.dart';
import 'package:malaeb/features/onboard/domain/entities/onboard_destination.dart';
import 'package:malaeb/features/onboard/domain/use_cases/complete_onboard_use_case.dart';
import 'package:malaeb/features/onboard/presentation/manager/onboard_bloc.dart';
import 'package:malaeb/features/onboard/presentation/manager/onboard_event.dart';
import 'package:malaeb/features/onboard/presentation/manager/onboard_state.dart';
import 'package:malaeb/features/profile/data/data_sources/local/mock_profile_local_data_source.dart';
import 'package:malaeb/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:malaeb/features/profile/domain/use_cases/get_player_profile_use_case.dart';
import 'package:malaeb/features/profile/presentation/manager/profile_bloc.dart';
import 'package:malaeb/features/profile/presentation/manager/profile_event.dart';
import 'package:malaeb/features/profile/presentation/manager/profile_state.dart';
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source.dart';
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source_impl.dart';
import 'package:malaeb/features/splash/data/models/splash_session_model.dart';
import 'package:malaeb/features/splash/data/repositories/splash_repository_impl.dart';
import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';
import 'package:malaeb/features/splash/domain/use_cases/resolve_splash_destination_use_case.dart';
import 'package:malaeb/features/splash/presentation/manager/splash_bloc.dart';
import 'package:malaeb/features/splash/presentation/manager/splash_event.dart';
import 'package:malaeb/features/splash/presentation/manager/splash_state.dart';
import 'package:malaeb/main.dart';

import 'package:malaeb/core/di/injection.dart';

class _FakeHomeRemoteDataSource implements ApiHomeRemoteDataSource {
  _FakeHomeRemoteDataSource({
    this.shouldFailOffers = false,
    this.shouldFailPitches = false,
    this.emptyPitches = false,
    this.delay = Duration.zero,
  });

  final bool shouldFailOffers;
  final bool shouldFailPitches;
  final bool emptyPitches;
  final Duration delay;

  @override
  Future<List<HotOfferModel>> getFeaturedOffers() async {
    if (shouldFailOffers) {
      throw Exception('Unable to load offers.');
    }
    return const [
      HotOfferModel(
        id: 'offer_1',
        badge: 'NIGHT KICKOFF DEAL',
        title: '20% Off Night Slots',
        subtitle: 'Valid on all Maadi & Nasr City pitches',
        discountPercent: 20,
        paymentMethod: 'Pay cash at venue',
      ),
      HotOfferModel(
        id: 'offer_2',
        badge: 'MORNING SPECIAL',
        title: '15% Off Morning Games',
        subtitle: 'Valid before 12 PM',
        discountPercent: 15,
        paymentMethod: 'Pay cash at venue',
      ),
    ];
  }

  @override
  Future<CategoryPitchesModel> getPitches({
    required PitchCategory category,
  }) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (shouldFailPitches) {
      throw Exception('Unable to load pitches.');
    }
    if (emptyPitches) {
      return CategoryPitchesModel(
        category: category,
        count: 0,
        pitches: const [],
      );
    }
    if (category == PitchCategory.indoor) {
      return const CategoryPitchesModel(
        category: PitchCategory.indoor,
        count: 1,
        pitches: [
          PitchModel(
            id: 'pitch_3',
            venueId: 'venue_3',
            name: 'Nasr City Dome Arena',
            category: PitchCategory.indoor,
            size: '5v5',
            location: 'Nasr City',
            distanceKm: 6.2,
            pricePerHour: 500,
            currency: 'EGP',
            nextFreeSlot: 'Tue, Dec 8 • 8:00 PM',
            paymentMethod: 'Cash',
            coverPhoto: AppAssets.pitchOutdoor2,
          ),
        ],
      );
    }
    return const CategoryPitchesModel(
      category: PitchCategory.outdoor,
      count: 2,
      pitches: [
        PitchModel(
          id: 'pitch_1',
          venueId: 'venue_1',
          name: 'Maadi Turf Arena',
          category: PitchCategory.outdoor,
          size: '5v5',
          location: 'Degla, Maadi',
          distanceKm: 2.4,
          pricePerHour: 450,
          currency: 'EGP',
          nextFreeSlot: 'Tue, Dec 8 • 7:00 PM',
          paymentMethod: 'Cash',
          coverPhoto: AppAssets.pitchOutdoor1,
        ),
        PitchModel(
          id: 'pitch_2',
          venueId: 'venue_2',
          name: 'Zamalek Youth Stadium',
          category: PitchCategory.outdoor,
          size: '7v7',
          location: 'Gezira Island',
          distanceKm: 5.1,
          pricePerHour: 600,
          currency: 'EGP',
          nextFreeSlot: 'Wed, Dec 9 • 9:00 PM',
          paymentMethod: 'Cash',
          coverPhoto: AppAssets.pitchOutdoor2,
        ),
      ],
    );
  }
}

class _FakeAuthRepo implements AuthRepo {
  _FakeAuthRepo({
    this.shouldFailSignOut = false,
    this.signOutErrorMessage = 'Failed to sign out.',
  });

  final bool shouldFailSignOut;
  final String signOutErrorMessage;

  static const AuthUserEntity _defaultUser = AuthUserEntity(
    id: 'usr_c90163fc83bb',
    fullName: 'Ahmed Baheg',
    phoneNumber: '01015774093',
  );

  @override
  Future<Result<AuthUserEntity>> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    final normalized = phoneNumber.replaceAll(RegExp(r'\s+'), '');
    if (normalized != '01015774093' || password != '123456789') {
      return const Failure(
        errorMessage: 'Invalid phone number or password.',
        statusCode: 401,
      );
    }
    return const Success(data: _defaultUser);
  }

  @override
  Future<Result<AuthUserEntity>> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    final normalized = phoneNumber.replaceAll(RegExp(r'\s+'), '');
    if (normalized == '01015774093') {
      return const Failure(
        errorMessage: 'This phone number is already registered.',
        statusCode: 409,
      );
    }
    return Success(
      data: AuthUserEntity(
        id: 'usr_new_1',
        fullName: fullName.trim(),
        phoneNumber: normalized,
      ),
    );
  }

  @override
  Future<Result<void>> signOut() async {
    if (shouldFailSignOut) {
      return Failure(errorMessage: signOutErrorMessage, statusCode: 500);
    }
    return const Success(data: null);
  }
}

AuthBloc _buildFakeAuthBloc(AuthRepo repo) {
  return AuthBloc(
    signInUseCase: SignInUseCase(authRepo: repo),
    createAccountUseCase: CreateAccountUseCase(authRepo: repo),
    signOutUseCase: SignOutUseCase(authRepo: repo),
  );
}

void _registerTestAuthBloc(AuthRepo repo) {
  getIt.allowReassignment = true;
  getIt.registerFactory<AuthBloc>(() => _buildFakeAuthBloc(repo));
}

void _registerTestHomeBlocs([ApiHomeRemoteDataSource? remoteDataSource]) {
  final repository = HomeRepoImpl(
    remoteDataSource: remoteDataSource ?? _FakeHomeRemoteDataSource(),
  );
  getIt.allowReassignment = true;
  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(getPitchesUseCase: GetPitchesUseCase(homeRepo: repository)),
  );
  getIt.registerFactory<HotOfferBloc>(
    () => HotOfferBloc(
      getFeatureOfferUseCase: GetFeatureOfferUseCase(homeRepo: repository),
    ),
  );
  getIt.registerFactory<ChatBloc>(
    () => ChatBloc(
      getChatThread: GetChatThreadUseCase(ChatRepositoryImpl(MockChatLocalDataSource())),
      sendChatMessage: SendChatMessageUseCase(ChatRepositoryImpl(MockChatLocalDataSource())),
    ),
  );
  getIt.registerFactory<PitchBloc>(
    () => PitchBloc(
      getPitchDetailsUseCase: GetPitchDetailsUseCase(
        pitchRepo: PitchRepoImpl(
          apiPitchRemoteDataSource: const _FakePitchDetailsRemoteDataSource(),
        ),
      ),
    ),
  );
}

class _FakePitchDetailsRemoteDataSource implements ApiPitchRemoteDataSource {
  const _FakePitchDetailsRemoteDataSource({this.delay = Duration.zero});
  final Duration delay;

  @override
  Future<details.PitchModel> getPitch(String pitchId) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    return details.PitchModel(
      id: pitchId,
      venueId: 'venue_maadi_01',
      name: 'Maadi Turf Arena',
      category: 'outdoor',
      size: '5v5',
      pricePerHour: 450,
      currency: 'EGP',
      paymentMethod: 'Cash',
      address: 'St. 216, Degla, Maadi, Cairo',
      location: const details_loc.PitchLocationModel(
        address: 'St. 216, Degla, Maadi, Cairo',
        distanceKm: 2.4,
        lat: 29.9602,
        lng: 31.2569,
      ),
      photos: const ['/images/pitch_outdoor_1.jpg'],
      schedule: const [
        details_sched.PitchScheduleModel(
          day: 'Mon',
          date: '2026-12-14',
          slots: [
            details_slot.PitchSlotModel(time: '6:00 PM', status: 'free'),
            details_slot.PitchSlotModel(time: '7:00 PM', status: 'free'),
          ],
        ),
      ],
    );
  }
}

class _FakeOnboardLocalDataSource implements OnboardLocalDataSource {
  _FakeOnboardLocalDataSource({this.completed = false});

  bool completed;

  @override
  Future<void> saveOnboardCompleted() async {
    completed = true;
  }

  @override
  Future<bool> isOnboardCompleted() async => completed;
}

class _FakeAuthLocalDataSource implements AuthLocalDataSource {
  _FakeAuthLocalDataSource({this.token});

  String? token;

  @override
  Future<void> saveToken(String token) async {
    this.token = token;
  }

  @override
  Future<String?> getToken() async => token;

  @override
  Future<void> deleteToken() async {
    token = null;
  }
}

class _FakeSplashLocalDataSource implements SplashLocalDataSource {
  const _FakeSplashLocalDataSource({
    this.delay = Duration.zero,
    this.hasCompletedOnboard = false,
    this.isSignedIn = false,
  });

  final Duration delay;
  final bool hasCompletedOnboard;
  final bool isSignedIn;

  @override
  Future<SplashSessionModel> getSplashSession() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    return SplashSessionModel(
      hasCompletedOnboard: hasCompletedOnboard,
      isSignedIn: isSignedIn,
    );
  }
}

void _registerTestStartupBlocs({
  bool hasCompletedOnboard = false,
  String? savedToken,
  Duration splashDelay = const Duration(seconds: 5),
}) {
  final onboardDataSource = _FakeOnboardLocalDataSource(
    completed: hasCompletedOnboard,
  );
  final authLocalDataSource = _FakeAuthLocalDataSource(token: savedToken);
  final onboardRepo = OnboardRepositoryImpl(localDataSource: onboardDataSource);
  final splashRepo = SplashRepositoryImpl(
    localDataSource: SplashLocalDataSourceImpl(
      onboardLocalDataSource: onboardDataSource,
      authLocalDataSource: authLocalDataSource,
      delay: splashDelay,
    ),
  );
  getIt.allowReassignment = true;
  getIt.registerFactory<OnboardBloc>(
    () => OnboardBloc(
      completeOnboardUseCase: CompleteOnboardUseCase(
        onboardRepository: onboardRepo,
      ),
    ),
  );
  getIt.registerFactory<SplashBloc>(
    () => SplashBloc(
      resolveSplashDestinationUseCase: ResolveSplashDestinationUseCase(
        splashRepository: splashRepo,
      ),
    ),
  );
}

void _setScreenSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    _registerTestAuthBloc(_FakeAuthRepo());
    _registerTestHomeBlocs();
    _registerTestStartupBlocs();
  });

  group('Validation', () {
    test('validates name, phone (with spaces), and password', () {
      expect(Validation.validateName(''), isNotNull);
      expect(Validation.validateName('Omar El-Sayed'), isNull);

      expect(Validation.validatePhone(''), isNotNull);
      expect(Validation.validatePhone('12345'), isNotNull);
      expect(Validation.validatePhone('010 9482 3105'), isNull);
      expect(Validation.validatePhone('01094823105'), isNull);

      expect(Validation.validatePassword(''), isNotNull);
      expect(Validation.validatePassword('12345'), isNotNull);
      expect(Validation.validatePassword('123456'), isNull);
    });
  });

  group('OnboardBloc', () {
    test(
      'marks onboarding complete and emits destination for events',
      () async {
        final dataSource = _FakeOnboardLocalDataSource();
        final repository = OnboardRepositoryImpl(localDataSource: dataSource);
        final bloc = OnboardBloc(
          completeOnboardUseCase: CompleteOnboardUseCase(
            onboardRepository: repository,
          ),
        );

        bloc.add(const OnboardGetStartedPressed());
        await expectLater(
          bloc.stream,
          emits(
            isA<OnboardNavigate>().having(
              (state) => state.destination,
              'destination',
              OnboardDestination.getStarted,
            ),
          ),
        );
        expect(await dataSource.isOnboardCompleted(), isTrue);

        bloc.add(const OnboardExistingAccountPressed());
        await expectLater(
          bloc.stream,
          emits(
            isA<OnboardNavigate>().having(
              (state) => state.destination,
              'destination',
              OnboardDestination.existingAccount,
            ),
          ),
        );

        await bloc.close();
      },
    );
  });

  group('AuthBloc with FakeAuthRepo', () {
    test('handles successful and failed sign-in states', () async {
      final bloc = _buildFakeAuthBloc(_FakeAuthRepo());

      bloc.add(
        const AuthSignInSubmitted(
          phoneNumber: '010 1577 4093',
          password: '123456789',
        ),
      );
      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AuthLoadingState>(),
          isA<AuthSuccessState>()
              .having((s) => s.userEntity.id, 'id', 'usr_c90163fc83bb')
              .having((s) => s.userEntity.fullName, 'fullName', 'Ahmed Baheg')
              .having(
                (s) => s.userEntity.phoneNumber,
                'phoneNumber',
                '01015774093',
              ),
        ]),
      );

      bloc.add(
        const AuthSignInSubmitted(
          phoneNumber: '01015774093',
          password: 'wrong',
        ),
      );
      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AuthLoadingState>(),
          isA<AuthFailureState>().having(
            (s) => s.errorMessage,
            'errorMessage',
            'Invalid phone number or password.',
          ),
        ]),
      );

      await bloc.close();
    });

    test('handles successful and failed account creation states', () async {
      final bloc = _buildFakeAuthBloc(_FakeAuthRepo());

      bloc.add(
        const AuthCreateAccountSubmitted(
          fullName: 'Ahmed Baheg',
          phoneNumber: '01011223344',
          password: 'secret123',
        ),
      );
      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AuthLoadingState>(),
          isA<AuthSuccessState>()
              .having((s) => s.userEntity.id, 'id', 'usr_new_1')
              .having((s) => s.userEntity.fullName, 'fullName', 'Ahmed Baheg')
              .having(
                (s) => s.userEntity.phoneNumber,
                'phoneNumber',
                '01011223344',
              ),
        ]),
      );

      bloc.add(
        const AuthCreateAccountSubmitted(
          fullName: 'Duplicate',
          phoneNumber: '01015774093',
          password: 'secret123',
        ),
      );
      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<AuthLoadingState>(),
          isA<AuthFailureState>().having(
            (s) => s.errorMessage,
            'errorMessage',
            'This phone number is already registered.',
          ),
        ]),
      );

      await bloc.close();
    });

    test('handles successful and failed sign-out states', () async {
      final successBloc = _buildFakeAuthBloc(_FakeAuthRepo());
      successBloc.add(const AuthSignOutSubmitted());
      await expectLater(
        successBloc.stream,
        emitsInOrder([isA<AuthLoadingState>(), isA<AuthInitialState>()]),
      );
      await successBloc.close();

      final failureBloc = _buildFakeAuthBloc(
        _FakeAuthRepo(
          shouldFailSignOut: true,
          signOutErrorMessage: 'Unable to clear session.',
        ),
      );
      failureBloc.add(const AuthSignOutSubmitted());
      await expectLater(
        failureBloc.stream,
        emitsInOrder([
          isA<AuthLoadingState>(),
          isA<AuthFailureState>().having(
            (s) => s.errorMessage,
            'errorMessage',
            'Unable to clear session.',
          ),
        ]),
      );
      await failureBloc.close();
    });
  });

  group('MalaebApp Onboard & Auth Views', () {
    testWidgets('renders English onboarding and navigates to Create Account', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go(AppRoutes.onboard);

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('MALAEB'), findsOneWidget);
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('CREATE YOUR ACCOUNT'), findsOneWidget);
      expect(find.text('Full Name'), findsOneWidget);
      expect(find.text('Phone Number'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows localized validation errors and submits Sign In', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go(AppRoutes.login);

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your phone number.'), findsOneWidget);
      expect(find.text('Please enter your password.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).at(0), '010 1577 4093');
      await tester.enterText(find.byType(TextFormField).at(1), '123456789');
      expect(find.text('This screen will be available soon.'), findsNothing);
      await tester.enterText(find.byType(TextFormField).at(0), '010 1577 4093');
      await tester.enterText(find.byType(TextFormField).at(1), 'wrongpass');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Invalid phone number or password.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).at(1), '123456789');
      await tester.tap(find.text('Sign In'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      expect(find.text('HOT OFFERS'), findsOneWidget);
      expect(find.text('BROWSE PITCHES'), findsOneWidget);
    });

    testWidgets(
      'shows validation, failure, and navigates to Home on Create Account',
      (tester) async {
        _setScreenSize(tester, const Size(390, 884));
        AppRouter.router.go(AppRoutes.register);

        await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Create Account'));
        await tester.pumpAndSettle();

        expect(find.text('Please enter your full name.'), findsOneWidget);
        expect(find.text('Please enter your phone number.'), findsOneWidget);
        expect(find.text('Please enter your password.'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField).at(0), 'Ahmed Baheg');
        await tester.enterText(
          find.byType(TextFormField).at(1),
          '010 1577 4093',
        );
        await tester.enterText(find.byType(TextFormField).at(2), 'secret123');
        await tester.tap(find.text('Create Account'));
        await tester.pumpAndSettle();

        expect(
          find.text('This phone number is already registered.'),
          findsOneWidget,
        );

        await tester.enterText(
          find.byType(TextFormField).at(1),
          '010 1122 3344',
        );
        await tester.tap(find.text('Create Account'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        await tester.pump(const Duration(milliseconds: 50));
        await tester.pumpAndSettle();

        expect(find.text('HOT OFFERS'), findsOneWidget);
        expect(find.text('BROWSE PITCHES'), findsOneWidget);
      },
    );

    testWidgets('renders Arabic RTL auth screens without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go(AppRoutes.register);

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('أنشئ حسابك'), findsOneWidget);
      expect(find.text('الاسم الكامل'), findsOneWidget);
      expect(find.text('رقم الهاتف'), findsOneWidget);
      expect(find.text('كلمة المرور'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('HomeBloc & HomeView', () {
    test(
      'HomeNavCubit switches tabs and ignores out-of-range indices',
      () async {
        final cubit = HomeNavCubit();
        expect(cubit.state, HomeNavCubit.homeIndex);

        cubit.selectTab(HomeNavCubit.chatIndex);
        expect(cubit.state, HomeNavCubit.chatIndex);

        cubit.selectTab(HomeNavCubit.profileIndex);
        expect(cubit.state, HomeNavCubit.profileIndex);

        cubit.selectTab(-1);
        cubit.selectTab(5);
        expect(cubit.state, HomeNavCubit.profileIndex);

        await cubit.close();
      },
    );

    test(
      'loads pitches via GetPitchesUseCase and switches outdoor/indoor',
      () async {
        final repository = HomeRepoImpl(
          remoteDataSource: _FakeHomeRemoteDataSource(),
        );
        final bloc = HomeBloc(
          getPitchesUseCase: GetPitchesUseCase(homeRepo: repository),
        );

        bloc.add(const HomeStarted());
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<HomeLoadingState>(),
            isA<HomeLoadedState>()
                .having(
                  (s) => s.selectedCategory,
                  'category',
                  PitchCategory.outdoor,
                )
                .having((s) => s.totalCount, 'totalCount', 2)
                .having((s) => s.filteredPitches.length, 'outdoor pitches', 2),
          ]),
        );

        bloc.add(const HomeCategorySelected(PitchCategory.indoor));
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<HomeLoadedState>()
                .having(
                  (s) => s.selectedCategory,
                  'category',
                  PitchCategory.indoor,
                )
                .having((s) => s.isLoadingCategory, 'loading', isTrue),
            isA<HomeLoadedState>()
                .having(
                  (s) => s.selectedCategory,
                  'category',
                  PitchCategory.indoor,
                )
                .having((s) => s.isLoadingCategory, 'loading', isFalse)
                .having((s) => s.filteredPitches.length, 'indoor pitches', 1),
          ]),
        );

        await bloc.close();

        final failureRepo = HomeRepoImpl(
          remoteDataSource: _FakeHomeRemoteDataSource(shouldFailPitches: true),
        );
        final failureBloc = HomeBloc(
          getPitchesUseCase: GetPitchesUseCase(homeRepo: failureRepo),
        );
        failureBloc.add(const HomeStarted());
        await expectLater(
          failureBloc.stream,
          emitsInOrder([
            isA<HomeLoadingState>(),
            isA<HomeErrorState>().having(
              (s) => s.message,
              'message',
              contains('Unable to load pitches'),
            ),
          ]),
        );
        await failureBloc.close();
      },
    );

    test(
      'HotOfferBloc loads multiple offer banners and handles errors',
      () async {
        final successRepo = HomeRepoImpl(
          remoteDataSource: _FakeHomeRemoteDataSource(),
        );
        final successBloc = HotOfferBloc(
          getFeatureOfferUseCase: GetFeatureOfferUseCase(homeRepo: successRepo),
        );

        successBloc.add(const HotOffersStarted());
        await expectLater(
          successBloc.stream,
          emitsInOrder([
            isA<HotOfferLoading>(),
            isA<HotOfferLoaded>()
                .having((s) => s.offers.length, 'offers count', 2)
                .having(
                  (s) => s.offers.first.title,
                  'first',
                  '20% Off Night Slots',
                )
                .having(
                  (s) => s.offers.last.title,
                  'second',
                  '15% Off Morning Games',
                ),
          ]),
        );
        await successBloc.close();

        final failureRepo = HomeRepoImpl(
          remoteDataSource: _FakeHomeRemoteDataSource(shouldFailOffers: true),
        );
        final failureBloc = HotOfferBloc(
          getFeatureOfferUseCase: GetFeatureOfferUseCase(homeRepo: failureRepo),
        );

        failureBloc.add(const HotOffersStarted());
        await expectLater(
          failureBloc.stream,
          emitsInOrder([
            isA<HotOfferLoading>(),
            isA<HotOfferError>().having(
              (s) => s.errorMessage,
              'errorMessage',
              contains('Unable to load offers'),
            ),
          ]),
        );
        await failureBloc.close();
      },
    );

    test('parses live CategoryPitchesModel JSON and resolves relative coverPhoto URLs', () {
      final model = CategoryPitchesModel.fromJson({
        'category': 'outdoor',
        'count': 21,
        'pitches': [
          {
            'id': 'pitch_nasr_03',
            'venueId': 'venue_nasr_01',
            'name': 'City Stars Outdoor Field',
            'category': 'outdoor',
            'size': '7v7',
            'location': 'Nasr City, Cairo',
            'distanceKm': 6.3,
            'pricePerHour': 750,
            'currency': 'EGP',
            'nextFreeSlot': 'Sat, Dec 12 • 6:00 PM',
            'paymentMethod': 'cash',
            'coverPhoto': '/images/pitches/nasr-citystars-1.jpg',
          },
        ],
      });

      expect(model.category, PitchCategory.outdoor);
      expect(model.count, 21);
      expect(
        model.pitches.single.coverPhoto,
        'https://malaeb-api.malaeb-api.workers.dev/images/pitches/nasr-citystars-1.jpg',
      );
      expect(
        Endpoints.resolveMediaUrl('https://cdn.example.com/a.jpg'),
        'https://cdn.example.com/a.jpg',
      );
    });

    testWidgets('renders HomeLoadingShimmer for 2s then HomeView and tabs', (
      tester,
    ) async {
      _registerTestHomeBlocs(
        _FakeHomeRemoteDataSource(delay: const Duration(seconds: 2)),
      );
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go(AppRoutes.home);

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pump();

      expect(find.byType(HomeLoadingShimmer), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(find.byType(HomeLoadingShimmer), findsNothing);
      expect(find.text('HOT OFFERS'), findsOneWidget);
      expect(find.text('2 Deals Today'), findsOneWidget);
      expect(find.byType(HotOfferCard), findsNWidgets(2));
      expect(
        tester
            .widgetList<HotOfferCard>(find.byType(HotOfferCard))
            .first
            .isFocused,
        isTrue,
      );
      expect(
        tester
            .widgetList<HotOfferCard>(find.byType(HotOfferCard))
            .last
            .isFocused,
        isFalse,
      );
      expect(find.text('20% Off Night Slots'), findsOneWidget);
      expect(find.text('15% Off Morning Games'), findsOneWidget);
      expect(find.text('-20%'), findsOneWidget);
      expect(find.text('-15%'), findsOneWidget);

      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(
        tester
            .widgetList<HotOfferCard>(find.byType(HotOfferCard))
            .first
            .isFocused,
        isFalse,
      );
      expect(
        tester
            .widgetList<HotOfferCard>(find.byType(HotOfferCard))
            .last
            .isFocused,
        isTrue,
      );
      expect(find.text('Maadi Turf Arena'), findsOneWidget);
      expect(find.text('Zamalek Youth Stadium'), findsOneWidget);

      await tester.tap(find.text('Indoor Pitches'));
      await tester.pumpAndSettle();

      expect(find.text('Nasr City Dome Arena'), findsOneWidget);
      expect(find.text('Maadi Turf Arena'), findsNothing);

      await tester.tap(find.text('Chat'));
      await tester.pumpAndSettle();
      expect(find.text('Coach Tarek • Maadi Turf'), findsOneWidget);
      expect(find.text('Active now'), findsOneWidget);
      expect(find.text('Today • Tue, Dec 8'), findsOneWidget);

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('HOT OFFERS'), findsOneWidget);
    });

    testWidgets('renders empty state when API returns zero pitches', (
      tester,
    ) async {
      _registerTestHomeBlocs(_FakeHomeRemoteDataSource(emptyPitches: true));
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go(AppRoutes.home);

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pumpAndSettle();

      expect(
        find.text('No pitches available in this category.'),
        findsOneWidget,
      );
      expect(find.text('0 Pitches'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders Arabic RTL HomeView without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go(AppRoutes.home);

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(find.text('أحدث العروض'), findsOneWidget);
      expect(find.text('تصفح الملاعب'), findsOneWidget);
      expect(find.text('الرئيسية'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('PitchDetailsView', () {
    testWidgets('renders PitchDetailsView and interacts with date/time slots', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go('${AppRoutes.pitchDetails}/pitch_maadi_01');

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('PITCH DETAILS'), findsOneWidget);
      expect(find.text('MAADI TURF ARENA'), findsOneWidget);
      expect(find.text('450 EGP • Cash'), findsOneWidget);

      await tester.tap(find.text('Mon'));
      await tester.pumpAndSettle();
      expect(find.text('Mon, Dec 14 • 6:00 PM'), findsOneWidget);

      await tester.tap(find.text('Book Pitch'));
      await tester.pumpAndSettle();
      expect(find.text('This screen will be available soon.'), findsOneWidget);
    });

    testWidgets('renders Arabic RTL PitchDetailsView without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go('${AppRoutes.pitchDetails}/pitch_maadi_01');

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('تفاصيل الملعب'), findsOneWidget);
      expect(find.text('اختر اليوم والتاريخ'), findsOneWidget);
      expect(find.text('احجز الملعب'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('ChatBloc & ChatView', () {
    test(
      'loads Coach Tarek mock conversation and appends sent messages',
      () async {
        final repository = ChatRepositoryImpl(MockChatLocalDataSource());
        final bloc = ChatBloc(
          getChatThread: GetChatThreadUseCase(repository),
          sendChatMessage: SendChatMessageUseCase(repository),
        );

        bloc.add(const ChatStarted());
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<ChatLoading>(),
            isA<ChatLoaded>()
                .having((s) => s.thread.coachName, 'coachName', 'Coach Tarek')
                .having((s) => s.thread.messages.length, 'messages count', 3),
          ]),
        );

        bloc.add(const ChatMessageSent('On my way now!'));
        await expectLater(
          bloc.stream,
          emits(
            isA<ChatLoaded>()
                .having((s) => s.thread.messages.length, 'messages count', 4)
                .having(
                  (s) => s.thread.messages.last.text,
                  'last',
                  'On my way now!',
                ),
          ),
        );

        await bloc.close();
      },
    );

    testWidgets('renders ChatView, sends message, and triggers call snackbar', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(390, 884));
      AppRouter.router.go(AppRoutes.chat);

      await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('Coach Tarek • Maadi Turf'), findsOneWidget);
      expect(find.text('Active now'), findsOneWidget);
      expect(find.text('Today • Tue, Dec 8'), findsOneWidget);
      expect(find.text('4:12 PM'), findsOneWidget);
      expect(find.text('4:15 PM'), findsOneWidget);
      expect(find.text('4:16 PM'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'See you at 6:45!');
      await tester.testTextInput.receiveAction(TextInputAction.send);
      await tester.pumpAndSettle();

      expect(find.text('See you at 6:45!'), findsOneWidget);
    });

    testWidgets('renders Arabic RTL ChatView without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go(AppRoutes.chat);

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('نشط الآن'), findsOneWidget);
      expect(find.text('Coach Tarek • Maadi Turf'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('ProfileBloc & ProfileView', () {
    test(
      'loads Omar El-Sayed mock profile, stats, and upcoming booking',
      () async {
        final repository = ProfileRepositoryImpl(
          const MockProfileLocalDataSource(),
        );
        final bloc = ProfileBloc(
          getPlayerProfile: GetPlayerProfileUseCase(repository),
        );

        bloc.add(const ProfileStarted());
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<ProfileLoading>(),
            isA<ProfileLoaded>()
                .having((s) => s.profile.fullName, 'fullName', 'Ahmed Baheg')
                .having((s) => s.profile.matchesCount, 'matches', 12)
                .having(
                  (s) => s.profile.upcomingBooking?.venueName,
                  'venueName',
                  'Maadi Turf Arena',
                ),
          ]),
        );

        await bloc.close();
      },
    );

    testWidgets(
      'renders Profile tab in HomeView, switches to Chat, triggers snackbars, and signs out',
      (tester) async {
        _setScreenSize(tester, const Size(390, 884));
        AppRouter.router.go(AppRoutes.home);

        await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        await tester.pump(const Duration(milliseconds: 50));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.text('PLAYER PROFILE'), findsOneWidget);
        expect(find.text('Ahmed Baheg'), findsOneWidget);
        expect(find.text('01015774093'), findsOneWidget);
        expect(find.text('Midfielder • Maadi'), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
        expect(find.text('CASH'), findsOneWidget);
        expect(find.text('UPCOMING BOOKING'), findsOneWidget);
        expect(find.text('450 EGP due at gate'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.edit_outlined));
        await tester.pumpAndSettle();
        expect(
          find.text('Profile editing will be available soon.'),
          findsOneWidget,
        );

        await tester.ensureVisible(find.text('Saved Pitches'));
        await tester.tap(find.text('Saved Pitches'));
        await tester.pumpAndSettle();
        expect(find.text('You have no saved pitches yet.'), findsOneWidget);

        await tester.ensureVisible(find.text('Message Venue'));
        await tester.tap(find.text('Message Venue'));
        await tester.pumpAndSettle();
        expect(find.text('Coach Tarek • Maadi Turf'), findsOneWidget);

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Sign Out'));
        await tester.tap(find.text('Sign Out'));
        await tester.pumpAndSettle();
        expect(find.text('WELCOME BACK'), findsOneWidget);
      },
    );

    testWidgets('renders Arabic RTL ProfileView without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go(AppRoutes.profile);

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('ملف اللاعب'), findsOneWidget);
      expect(find.text('الحجز القادم'), findsOneWidget);
      expect(find.text('الملاعب المحفوظة'), findsOneWidget);
      expect(find.text('تسجيل الخروج'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('SplashBloc & SplashView', () {
    test(
      'resolves onboard, login, and home dynamically from session flags',
      () async {
        Future<SplashDestination> resolve({
          required bool hasCompletedOnboard,
          required bool isSignedIn,
        }) async {
          final repository = SplashRepositoryImpl(
            localDataSource: _FakeSplashLocalDataSource(
              delay: Duration.zero,
              hasCompletedOnboard: hasCompletedOnboard,
              isSignedIn: isSignedIn,
            ),
          );
          final bloc = SplashBloc(
            resolveSplashDestinationUseCase: ResolveSplashDestinationUseCase(
              splashRepository: repository,
            ),
          );
          late SplashDestination result;
          bloc.add(const SplashStarted());
          await expectLater(
            bloc.stream,
            emitsInOrder([
              isA<SplashLoading>(),
              isA<SplashNavigate>().having(
                (s) {
                  result = s.destination;
                  return s.destination;
                },
                'destination',
                anything,
              ),
            ]),
          );
          await bloc.close();
          return result;
        }

        expect(
          await resolve(hasCompletedOnboard: false, isSignedIn: false),
          SplashDestination.onboard,
        );
        expect(
          await resolve(hasCompletedOnboard: true, isSignedIn: false),
          SplashDestination.login,
        );
        expect(
          await resolve(hasCompletedOnboard: true, isSignedIn: true),
          SplashDestination.home,
        );
      },
    );

    testWidgets(
      'renders SplashView then navigates dynamically to OnboardView',
      (tester) async {
        _setScreenSize(tester, const Size(390, 884));
        AppRouter.router.go(AppRoutes.splash);

        await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
        await tester.pump();

        expect(find.text('MALAEB'), findsOneWidget);
        expect(find.text('BOOK FOOTBALL PITCHES'), findsOneWidget);

        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        expect(find.text('OUTDOOR & INDOOR PITCHES'), findsOneWidget);
        expect(find.text('Get Started'), findsOneWidget);
      },
    );

    testWidgets('renders Arabic RTL SplashView without overflow on 320x568', (
      tester,
    ) async {
      _setScreenSize(tester, const Size(320, 568));
      AppRouter.router.go(AppRoutes.splash);

      await tester.pumpWidget(const MalaebApp(locale: Locale('ar')));
      await tester.pump();

      expect(find.text('ملاعب'), findsOneWidget);
      expect(find.text('احجز ملاعب كرة القدم'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      expect(find.text('ملاعب خارجية وداخلية'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test(
      'SplashLocalDataSourceImpl checks onboard flag and auth token accurately',
      () async {
        Future<SplashDestination> resolveFromStorage({
          required bool completedOnboard,
          String? token,
        }) async {
          final repo = SplashRepositoryImpl(
            localDataSource: SplashLocalDataSourceImpl(
              onboardLocalDataSource: _FakeOnboardLocalDataSource(
                completed: completedOnboard,
              ),
              authLocalDataSource: _FakeAuthLocalDataSource(token: token),
              delay: Duration.zero,
            ),
          );
          final result = await ResolveSplashDestinationUseCase(
            splashRepository: repo,
          )();
          if (result is Success<SplashDestination>) {
            return result.data;
          }
          throw Exception((result as Failure<SplashDestination>).errorMessage);
        }

        expect(
          await resolveFromStorage(completedOnboard: false, token: null),
          SplashDestination.onboard,
        );
        expect(
          await resolveFromStorage(completedOnboard: true, token: null),
          SplashDestination.login,
        );
        expect(
          await resolveFromStorage(completedOnboard: true, token: '   '),
          SplashDestination.login,
        );
        expect(
          await resolveFromStorage(completedOnboard: true, token: 'jwt_token'),
          SplashDestination.home,
        );
      },
    );

    testWidgets(
      'SplashView navigates to SignInView for returning signed-out user',
      (tester) async {
        _registerTestStartupBlocs(hasCompletedOnboard: true, savedToken: null);
        _setScreenSize(tester, const Size(390, 884));
        AppRouter.router.go(AppRoutes.splash);

        await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
        await tester.pump();
        expect(find.text('BOOK FOOTBALL PITCHES'), findsOneWidget);

        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        expect(find.text('WELCOME BACK'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'SplashView navigates to HomeView for returning signed-in user',
      (tester) async {
        _registerTestStartupBlocs(
          hasCompletedOnboard: true,
          savedToken: 'jwt_token',
        );
        _setScreenSize(tester, const Size(390, 884));
        AppRouter.router.go(AppRoutes.splash);

        await tester.pumpWidget(const MalaebApp(locale: Locale('en')));
        await tester.pump();
        expect(find.text('BOOK FOOTBALL PITCHES'), findsOneWidget);

        await tester.pump(const Duration(seconds: 5));
        await tester.pump(const Duration(seconds: 2));
        await tester.pump(const Duration(milliseconds: 50));
        await tester.pumpAndSettle();

        expect(find.text('HOT OFFERS'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    test('GetIt container resolves SplashBloc, OnboardBloc, HomeBloc, and HotOfferBloc cleanly', () async {
      final testGetIt = GetIt.asNewInstance()..init();
      final splashBloc = testGetIt<SplashBloc>();
      final onboardBloc = testGetIt<OnboardBloc>();
      final homeBloc = testGetIt<HomeBloc>();
      final hotOfferBloc = testGetIt<HotOfferBloc>();

      expect(splashBloc, isA<SplashBloc>());
      expect(onboardBloc, isA<OnboardBloc>());
      expect(homeBloc, isA<HomeBloc>());
      expect(hotOfferBloc, isA<HotOfferBloc>());

      await splashBloc.close();
      await onboardBloc.close();
      await homeBloc.close();
      await hotOfferBloc.close();
      await testGetIt.reset();
    });
  });
}
