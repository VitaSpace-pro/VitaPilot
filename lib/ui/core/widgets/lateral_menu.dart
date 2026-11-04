import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:vita_pilot/domain/models/dimension.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';

class LateralMenu extends StatelessWidget {
  const LateralMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final navViewModel = context.watch<NavigationViewModel>();
    final currentDimension = navViewModel.currentDimension;
    final l10n = AppLocalizations.of(context)!;

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.deepPurple),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                l10n.appTitle,
                style: const TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
          ...[
            const Dimension(id: 1, name: 'Mental', description: 'Mental wellness'),
            const Dimension(id: 2, name: 'Fitness', description: 'Physical training'),
          ].map((dimension) {
            final isSelected = dimension.id == currentDimension.id;
            final localizedName = dimension.id == 1 ? l10n.vitaMentalName : (dimension.id == 2 ? l10n.vitaFitnessName : dimension.name);
            final localizedDesc = dimension.id == 1 ? l10n.vitaMentalDesc : (dimension.id == 2 ? l10n.vitaFitnessDesc : dimension.description);
            return ListTile(
              leading: Icon(
                Icons.category,
                color: isSelected ? Colors.deepPurple : null,
              ),
              title: Text(
                localizedName,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.deepPurple : null,
                ),
              ),
              subtitle: Text(localizedDesc),
              selected: isSelected,
              onTap: () {
                final navViewModel = context.read<NavigationViewModel>();
                navViewModel.selectDimension(dimension);
                if (dimension.id == 1) {
                  navViewModel.selectBottomNavIndex(1); // Teachings index
                  context.go('/teachings');
                } else {
                  navViewModel.selectBottomNavIndex(0); // Dashboard index
                  context.go('/');
                }
                Navigator.pop(context);
              },
            );
          }),
          const Spacer(),
          const Divider(),
          // Previously "Notifications" was here; it was moved inside Settings.
          // ListTile(
          //   leading: const Icon(Icons.notifications),
          //   title: Text(l10n.notifications),
          //   onTap: () {
          //     Navigator.pop(context); // Close the drawer
          //     context.push('/notifications');
          //   },
          // ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: Text(l10n.addNewProgram),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              context.push('/add_new_program');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: Text(l10n.settings),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              context.push('/settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: Text(l10n.acquirePrograms),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              // Previously opened the "Coming Soon" placeholder:
              // context.push('/acquire_programs');
              context.push('/purchase_fitness_programs');
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
