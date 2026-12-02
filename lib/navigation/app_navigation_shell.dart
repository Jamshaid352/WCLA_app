import 'package:flutter/material.dart';

import '../screens/events_screen.dart';
import '../screens/heritage_explore_screen.dart';
import '../screens/home_screen.dart';
import '../screens/more_screen.dart';
import '../screens/tours_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_navigation.dart';
import 'app_route_observer.dart';

class AppNavigationShell extends StatefulWidget {
  const AppNavigationShell({super.key});

  @override
  State<AppNavigationShell> createState() => _AppNavigationShellState();
}

class _AppNavigationShellState extends State<AppNavigationShell> {
  final _selectedTab = ValueNotifier<int>(0);
  final Set<int> _visitedTabs = {0};
  late final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );
  late final List<NavigatorObserver> _tabObservers = List.generate(
    5,
    (_) => _TabRouteObserver(_handleTabRouteChanged),
  );

  void _handleTabRouteChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  void _selectTab(int index) {
    if (index == _selectedTab.value) {
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
      return;
    }
    _visitedTabs.add(index);
    _selectedTab.value = index;
  }

  Widget _rootScreen(int index) {
    switch (index) {
      case 0:
        return ValueListenableBuilder<int>(
          valueListenable: _selectedTab,
          builder:
              (context, selected, _) => HomeScreen(
                isActive: selected == 0,
                onNavigateToTab: _selectTab,
              ),
        );
      case 1:
        return const HeritageExploreScreen();
      case 2:
        return const EventsScreen();
      case 3:
        return const ToursScreen();
      default:
        return const MoreScreen();
    }
  }

  Widget _tabNavigator(int index) {
    return Navigator(
      key: _navigatorKeys[index],
      observers: [if (index == 0) appRouteObserver, _tabObservers[index]],
      onGenerateRoute: (settings) {
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => _rootScreen(index),
        );
      },
    );
  }

  @override
  void dispose() {
    _selectedTab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _selectedTab,
      builder: (context, selected, _) {
        final activeNavigator = _navigatorKeys[selected].currentState;
        final activeCanPop = activeNavigator?.canPop() ?? false;
        return Scaffold(
          backgroundColor: AppColors.paper,
          body: PopScope<Object?>(
            canPop: !activeCanPop,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) activeNavigator?.maybePop();
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                for (var index = 0; index < _navigatorKeys.length; index++)
                  Positioned.fill(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeInOut,
                      opacity: index == selected ? 1 : 0,
                      child:
                          _visitedTabs.contains(index)
                              ? IgnorePointer(
                                ignoring: index != selected,
                                child: ExcludeSemantics(
                                  excluding: index != selected,
                                  child: TickerMode(
                                    enabled: index == selected,
                                    child: _tabNavigator(index),
                                  ),
                                ),
                              )
                              : const SizedBox.shrink(),
                    ),
                  ),
              ],
            ),
          ),
          bottomNavigationBar: AppBottomNavigation(
            selectedIndex: selected,
            onSelected: (index, _) => _selectTab(index),
          ),
        );
      },
    );
  }
}

class _TabRouteObserver extends NavigatorObserver {
  _TabRouteObserver(this.onChanged);

  final VoidCallback onChanged;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    onChanged();
  }
}
