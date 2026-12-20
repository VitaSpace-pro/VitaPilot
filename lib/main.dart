import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:life_system/core/routing/app_router.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await dotenv.load(fileName: ".env");
  
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    publishableKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  final localStorageService = LocalStorageService();
  await localStorageService.init();
  final fitnessRepository = FitnessRepository(localStorageService);
  final promotionsRepository = PromotionsRepository(localStorageService);

  // Pull promotions on app launch if enabled (Offline-First cache)
  if (localStorageService.getPromotionsEnabled()) {
    promotionsRepository.fetchAndCachePromotions();
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<LocalStorageService>.value(value: localStorageService),
        ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepository),
        ChangeNotifierProvider<PromotionsRepository>.value(value: promotionsRepository),
        ChangeNotifierProvider(create: (_) => NavigationViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel(fitnessRepository, localStorageService)),
        ChangeNotifierProvider(create: (_) => FitnessViewModel(fitnessRepository, localStorageService)),
        ChangeNotifierProvider(
          create: (_) => PromotionBannerViewModel(promotionsRepository, localStorageService),
        ),
      ],
      child: const PilotApp(),
    ),
  );
}

class PilotApp extends StatelessWidget {
  const PilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsViewModel = context.watch<SettingsViewModel>();

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: settingsViewModel.themeMode,
      locale: settingsViewModel.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: appRouter,
    );
  }
}
