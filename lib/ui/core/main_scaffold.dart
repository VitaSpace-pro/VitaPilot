import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/ui/core/widgets/lateral_menu.dart';
import 'package:life_system/ui/core/widgets/dynamic_bottom_nav.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:life_system/l10n/app_localizations.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final navViewModel = context.watch<NavigationViewModel>();
    final currentDimension = navViewModel.currentDimension;
    final l10n = AppLocalizations.of(context)!;

    String subTitle = '';
    final location = GoRouterState.of(context).matchedLocation;

    if (currentDimension.id == 1) { // Mental
      if (location == '/teachings') {
        subTitle = l10n.teachings;
      } else if (location == '/practices') {
        subTitle = l10n.practices;
      } else if (location == '/progress') {
        subTitle = l10n.progress;
      } else {
        subTitle = l10n.dashboard;
      }
    } else { // Fitness
      if (location == '/practices') {
        subTitle = l10n.practices;
      } else if (location == '/progress') {
        subTitle = l10n.progress;
      } else {
        subTitle = l10n.dashboard;
      }
    }

    final fullTitle = '${currentDimension.name} - $subTitle';

    return Scaffold(
      appBar: AppBar(
        title: Text(fullTitle),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        // DISABLED: Purchase screen is now opened from the lateral menu
        // option "Acquire Programs or Modules".
        // actions: [
        //   if (currentDimension.id == 2)
        //     IconButton(
        //       icon: const Icon(Icons.add),
        //       onPressed: () {
        //         context.push('/purchase_fitness_programs');
        //       },
        //     ),
        // ],
      ),
      drawer: const LateralMenu(),
      body: child,
      bottomNavigationBar: const DynamicBottomNav(),
    );
  }
}
