import 'package:flashy_tab_bar2/flashy_tab_bar2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/utils/route/routes_name.dart';
import 'package:tarrot/views/chat/user_chat_list_view.dart';

import '/resources/constants/colors.dart';
import '/view_model/commom_view_model/selected_tab_view_model.dart';
import '/views/home/home_view.dart';
import '/views/profile/profile/profile_view.dart';
import '/views/search_profiles/search_profiles_view.dart';

class BottomNavigationView extends StatefulWidget {
  const BottomNavigationView({super.key});

  @override
  State<BottomNavigationView> createState() => _BottomNavigationViewState();
}

class _BottomNavigationViewState extends State<BottomNavigationView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushNamed(context, RouteName.inAppPurchaseView);
    });
  }

  @override
  void dispose() {
    super.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersive,
      overlays: SystemUiOverlay.values,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Consumer<SelectedTabViewModel>(
        builder: (context, value, child) {
          return _pages[value.selectedTab];
        },
      ),
      bottomNavigationBar: Consumer<SelectedTabViewModel>(
        builder: (context, value, child) {
          return FlashyTabBar(
            selectedIndex: value.selectedTab,
            showElevation: true,
            backgroundColor: TarotColors.containerColor,
            onItemSelected: (index) => value.changeTab(index),
            items: [
              FlashyTabBarItem(
                icon: const Icon(Iconsax.home),
                title: const Text('Home'),
                activeColor: TarotColors.textWhite,
              ),
              FlashyTabBarItem(
                icon: const Icon(Iconsax.search_favorite),
                title: const Text('Search'),
                activeColor: TarotColors.textWhite,
              ),
              FlashyTabBarItem(
                icon: const Icon(Iconsax.direct_inbox),
                title: const Text('Inbox'),
                activeColor: TarotColors.textWhite,
              ),
              FlashyTabBarItem(
                icon: const Icon(Iconsax.user),
                title: const Text('Profile'),
                activeColor: TarotColors.textWhite,
              ),
            ],
          );
        },
      ),
    );
  }

  final List<Widget> _pages = [
    const HomeView(),
    const SearchProfileView(),
    const UserChatListView(),
    const ProfileView(),
  ];
}
