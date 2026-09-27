import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/ui/core/widgets/lateral_menu.dart';
import 'package:vita_pilot/ui/core/widgets/dynamic_bottom_nav.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final currentDimension = context.watch<NavigationViewModel>().currentDimension;

    return Scaffold(
      appBar: AppBar(
        title: Text(currentDimension.name),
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
