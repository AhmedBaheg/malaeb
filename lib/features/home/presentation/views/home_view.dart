import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_navigation_bar.dart';
import '../../../chat/presentation/widgets/chat_tab_body.dart';
import '../../../profile/presentation/widgets/profile_tab_body.dart';
import '../widgets/home_tab_body.dart';

/// Root Home shell view managing bottom navigation tabs identically to the reference.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int currentIndex = 0;

  late final List<Widget> pages = [
    HomeTabBody(onProfileTap: () => setState(() => currentIndex = 2)),
    const ChatTabBody(),
    ProfileTabBody(onMessageVenueTap: () => setState(() => currentIndex = 1)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
      body: pages.elementAt(currentIndex),
    );
  }
}
