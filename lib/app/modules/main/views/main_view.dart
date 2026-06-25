import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:tmdb_movie/app/modules/detail/views/detail_view.dart';

import 'package:tmdb_movie/app/modules/home/views/home_view.dart';
import 'package:tmdb_movie/app/modules/profile/views/profile_view.dart';
import 'package:tmdb_movie/app/modules/watchlist/views/watchlist_view.dart';
import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  static const _pages = [
    HomeView(),
    WatchlistView(),
    ProfileView(),
    // DetailView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Obx(
              () => GNav(
                selectedIndex: controller.currentIndex.value,
                onTabChange: controller.changeTab,
                rippleColor: Colors.grey[300]!,
                hoverColor: Colors.grey[100]!,
                gap: 8,
                activeColor: Colors.white,
                iconSize: 24,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                duration: const Duration(milliseconds: 400),
                tabBackgroundColor: const Color.fromRGBO(63, 85, 198, 1),
                color: Colors.black,
                tabs: const [
                  GButton(icon: Icons.home_outlined, text: 'Home'),
                  GButton(icon: Icons.favorite_outline, text: 'Watchlist'),
                  GButton(icon: Icons.person_2_outlined, text: 'Profile'),
                  // GButton(icon: Icons.info_outline, text: 'Detail'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfilePlaceholder extends StatelessWidget {
  const _ProfilePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Profile segera hadir')),
    );
  }
}