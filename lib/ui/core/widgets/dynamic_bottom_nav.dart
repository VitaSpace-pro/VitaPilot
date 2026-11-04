import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';

class DynamicBottomNav extends StatelessWidget {
  const DynamicBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final navViewModel = context.watch<NavigationViewModel>();
    final currentDimension = navViewModel.currentDimension;

    final l10n = AppLocalizations.of(context)!;

    List<BottomNavigationBarItem> items = [];
    List<String> routes = [];

    // Determine tabs based on Dimension
    // id 1: Vita-Mental
    if (currentDimension.id == 1) {
      items = [
        BottomNavigationBarItem(icon: const Icon(Icons.dashboard), label: l10n.dashboard),
        BottomNavigationBarItem(icon: const Icon(Icons.school), label: l10n.teachings),
        BottomNavigationBarItem(icon: const Icon(Icons.check_circle), label: l10n.practices),
        BottomNavigationBarItem(icon: const Icon(Icons.show_chart), label: l10n.progress),
      ];
      routes = ['/', '/teachings', '/practices', '/progress'];
    } else {
      // id 2: Vita-Fitness (No Teachings module)
      items = [
        BottomNavigationBarItem(icon: const Icon(Icons.dashboard), label: l10n.dashboard),
        BottomNavigationBarItem(icon: const Icon(Icons.directions_run), label: l10n.practices),
        BottomNavigationBarItem(icon: const Icon(Icons.show_chart), label: l10n.progress),
      ];
      routes = ['/', '/practices', '/progress'];
    }

    // Determine current index based on active route
    final location = GoRouterState.of(context).matchedLocation;
    final routeIndex = routes.indexOf(location);
    final currentIndex = (routeIndex != -1 && routeIndex < items.length)
        ? routeIndex
        : (navViewModel.currentBottomNavIndex < items.length
            ? navViewModel.currentBottomNavIndex
            : 0);

    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepPurple,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        navViewModel.selectBottomNavIndex(index);
        context.go(routes[index]);
      },
      items: items,
    );
  }
}
