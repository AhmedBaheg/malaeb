import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_navigation_bar.dart';
import '../../../chat/presentation/widgets/chat_tab_body.dart';
import '../../../profile/presentation/views/profile_view.dart';
import '../manager/home_nav_cubit.dart';
import '../widgets/home_tab_body.dart';

/// Root Home shell view managing bottom navigation tabs via [HomeNavCubit].
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final navCubit = context.read<HomeNavCubit>();
    final pages = [
      HomeTabBody(
        onProfileTap: () => navCubit.selectTab(HomeNavCubit.profileIndex),
      ),
      const ChatTabBody(),
      ProfileView(
        useScaffold: false,
        onMessageVenueTap: () => navCubit.selectTab(HomeNavCubit.chatIndex),
      ),
    ];

    return BlocBuilder<HomeNavCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          backgroundColor: AppColors.lightBackground,
          bottomNavigationBar: AppBottomNavigationBar(
            currentIndex: currentIndex,
            onTap: navCubit.selectTab,
          ),
          body: pages.elementAt(currentIndex),
        );
      },
    );
  }
}
