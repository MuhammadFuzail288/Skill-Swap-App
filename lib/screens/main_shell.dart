import 'package:flutter/material.dart';

import '../navigation/app_navigator.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'search_filter_screen.dart';
import 'skill_list_screen.dart';

/// Holds the bottom tab bar (Home, Skills, Search) shown on the three
/// main screens. Add, Detail and Edit open on top of it (stack navigation).
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppNavigator.currentTab,
      builder: (context, index, _) {
        return PopScope(
          // Back on Skills or Search returns to Home before leaving the app.
          canPop: index == AppNavigator.homeTab,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) AppNavigator.goToTab(AppNavigator.homeTab);
          },
          child: Scaffold(
            body: IndexedStack(
              index: index,
              children: const [
                HomeScreen(),
                SkillListScreen(),
                SearchFilterScreen(),
              ],
            ),
            bottomNavigationBar: DecoratedBox(
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.borderColor)),
              ),
              child: BottomNavigationBar(
                currentIndex: index,
                onTap: AppNavigator.goToTab,
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppTheme.backgroundColor,
                elevation: 0,
                selectedItemColor: AppTheme.primaryColor,
                unselectedItemColor: AppTheme.textColor,
                selectedLabelStyle: AppTheme.captionStyle.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: AppTheme.captionStyle,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.people_alt_rounded),
                    label: 'Skills',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search_rounded),
                    label: 'Search',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
