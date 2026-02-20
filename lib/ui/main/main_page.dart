import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc_template/di/di.dart';
import 'package:flutter_bloc_template/navigation/router.dart';

import '../../base/constants/ui/app_colors.dart';
import '../../base/constants/ui/app_text_styles.dart';
import '../../base/navigator/app_navigator.dart';
import '../../domain/entity/enum/enum.dart';
import '../../navigation/app_navigator_impl.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.sizeOf(context).shortestSide >= 768;

    if (isLargeScreen) {
      return _buildLargeScreenLayout();
    }
    return _buildSmallScreenLayout();
  }

  Widget _buildSmallScreenLayout() {
    return AutoTabsScaffold(
      routes: SL.get<AppRouter>().tabRoutes,
      transitionBuilder: (context, child, animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      bottomNavigationBuilder: (context, tabsRouter) {
        (SL.get<AppNavigator>() as AppNavigatorImpl).tabsRouter = tabsRouter;
        return _buildBottomNav(tabsRouter);
      },
    );
  }

  Widget _buildLargeScreenLayout() {
    return AutoTabsRouter(
      routes: SL.get<AppRouter>().tabRoutes,
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        (SL.get<AppNavigator>() as AppNavigatorImpl).tabsRouter = tabsRouter;
        return Row(
          children: [
            NavigationRail(
              selectedIndex: tabsRouter.activeIndex,
              onDestinationSelected: (index) {
                tabsRouter.setActiveIndex(index);
              },
              labelType: NavigationRailLabelType.none,
              backgroundColor: Colors.white,
              leading: const SizedBox.shrink(),
              selectedIconTheme:
                  IconThemeData(color: AppColors.current.primary500),
              unselectedIconTheme:
                  IconThemeData(color: AppColors.current.greyscale500),
              destinations: BottomTab.values
                  .map((e) => NavigationRailDestination(
                        icon: e.fromUnselectedWidget(),
                        selectedIcon: e.fromSelectedWidget(),
                        label: Text(e.fromTitle()),
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ))
                  .toList(),
            ),
            VerticalDivider(
                thickness: 1, width: 1, color: AppColors.current.greyscale200),
            Expanded(child: child),
          ],
        );
      },
    );
  }

  Widget _buildBottomNav(TabsRouter tabsRouter) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        onTap: (index) {
          tabsRouter.setActiveIndex(index);
        },
        currentIndex: tabsRouter.activeIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedLabelStyle: AppTextStyles.bodyXSmallBold
            .copyWith(color: AppColors.current.primary500),
        unselectedLabelStyle: AppTextStyles.bodyXSmallBold
            .copyWith(color: AppColors.current.greyscale500),
        unselectedFontSize: 12,
        selectedFontSize: 12,
        useLegacyColorScheme: false,
        items: BottomTab.values
            .mapIndexed<BottomNavigationBarItem>(
                (idx, e) => BottomNavigationBarItem(
                      icon: e.fromUnselectedWidget(),
                      activeIcon: e.fromSelectedWidget(),
                      label: e.fromTitle(),
                    ))
            .toList(),
      ),
    );
  }
}
