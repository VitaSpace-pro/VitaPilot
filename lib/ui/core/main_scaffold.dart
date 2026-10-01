import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/ui/core/widgets/lateral_menu.dart';
import 'package:vita_pilot/ui/core/widgets/dynamic_bottom_nav.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final navViewModel = context.watch<NavigationViewModel>();
    final currentDimension = navViewModel.currentDimension;
    final l10n = AppLocalizations.of(context)!;

    String subTitle = '';
    final index = navViewModel.currentBottomNavIndex;

    if (currentDimension.id == 1) { // Mental
      if (index == 0) {
        subTitle = l10n.dashboard;
      } else if (index == 1) {
        subTitle = l10n.teachings;
      } else if (index == 2) {
        subTitle = l10n.practices;
      } else if (index == 3) {
        subTitle = l10n.progress;
      }
    } else { // Fitness
      if (index == 0) {
        subTitle = l10n.dashboard;
      } else if (index == 1) {
        subTitle = l10n.practices;
      } else if (index == 2) {
        subTitle = l10n.progress;
      }
    }

    if (subTitle.isEmpty) {
      subTitle = l10n.dashboard;
    }

    final fullTitle = '${currentDimension.name} - $subTitle';

    return Scaffold(
      appBar: AppBar(
        title: Text(fullTitle),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          if (currentDimension.id == 2)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                context.push('/purchase_fitness_programs');
              },
            ),
        ],
      ),
      drawer: const LateralMenu(),
      body: child,
      bottomNavigationBar: const DynamicBottomNav(),
    );
  }
}
