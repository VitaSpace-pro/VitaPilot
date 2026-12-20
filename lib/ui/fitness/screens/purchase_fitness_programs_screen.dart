import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';
import 'package:life_system/ui/fitness/viewmodels/purchase_fitness_discovery_viewmodel.dart';
import 'package:life_system/ui/fitness/widgets/discovery_catalog_cards.dart';
import 'package:life_system/ui/fitness/widgets/discovery_empty_state.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_bar.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_sheet.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/services/media_download_service.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
// Legacy imports kept commented for reference with legacy client-side dropdown filters:
// import 'package:life_system/domain/models/catalog_fitness_program.dart';
// import 'package:life_system/domain/models/fitness_program_tags_ext.dart';
// import 'package:life_system/domain/models/catalog_tracking_module.dart';
// import 'package:life_system/domain/models/catalog_status.dart';
// import 'package:life_system/domain/models/user_training_plan.dart';
// import 'package:life_system/domain/models/user_workout.dart';

class PurchaseFitnessProgramsScreen extends StatefulWidget {
  final SupabaseSyncRepository? syncRepository;
  final MediaDownloadService? mediaDownloadService;

  const PurchaseFitnessProgramsScreen({
    super.key,
    this.syncRepository,
    this.mediaDownloadService,
  });

  @override
  State<PurchaseFitnessProgramsScreen> createState() =>
      _PurchaseFitnessProgramsScreenState();
}

class _PurchaseFitnessProgramsScreenState
    extends State<PurchaseFitnessProgramsScreen> {
  // --- LEGACY CLIENT-SIDE DROPDOWN FILTER STATE (Commented out per Rule 16; replaced by v6.1 RPC filters) ---
  // String? _selectedCategory;
  // String? _selectedLocation;
  // String? _selectedEquipment;
  // String? _selectedWorkoutType;
  // String? _selectedBodyPart;
  // String? _selectedDifficulty;
  //
  // List<CatalogTrackingModule>? _catalogUserTrackingModules;
  // List<CatalogFitnessProgram>? _catalogFitnessPrograms;
  // List<UserTrainingPlan>? _catalogTrainingPlans;
  // List<UserWorkout>? _catalogWorkouts;
  // bool _isLoadingModules = false;
  // bool _isLoadingPrograms = false;
  // bool _isLoadingTrainingPlans = false;
  // bool _isLoadingWorkouts = false;
  //
  // String? _selectedPlanDifficulty;
  // String? _selectedPlanEquipment;
  //
  // String? _selectedWorkoutGoal;
  // String? _selectedWorkoutDifficulty;
  // String? _selectedWorkoutEquipment;

  PurchaseFitnessDiscoveryViewModel? _discoveryViewModel;
  bool _initialized = false;

  LocalStorageService _resolveLocalStorage() {
    try {
      return Provider.of<LocalStorageService>(context, listen: false);
    } catch (_) {
      return LocalStorageService();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _discoveryViewModel = PurchaseFitnessDiscoveryViewModel(
        localStorage: _resolveLocalStorage(),
        syncRepository: widget.syncRepository,
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final locale = Localizations.localeOf(context).languageCode;
        try {
          context.read<FitnessViewModel>().fetchCategoryNames(locale);
        } catch (_) {}
        _discoveryViewModel?.loadAll(locale);
      });
    }
  }

  @override
  void dispose() {
    _discoveryViewModel?.dispose();
    super.dispose();
  }

  Future<void> _openFilterSheet(int tabIndex) async {
    final vm = _discoveryViewModel;
    if (vm == null) return;

    final result = await showModalBottomSheet<DiscoveryFilterSheetResult>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => DiscoveryFilterSheet(
        initialProfile: vm.profile,
        initialMaxWorkoutMinutes: vm.maxWorkoutMinutes,
        initialFreeSamplesOnly: vm.freeSamplesOnly,
        showWorkoutFilters: tabIndex == 2,
      ),
    );

    if (result != null && mounted) {
      await vm.applyFilters(
        result.profile,
        maxMinutes: result.maxWorkoutMinutes,
        freeOnly: result.freeSamplesOnly,
        updateWorkoutExtras: tabIndex == 2,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = _discoveryViewModel!;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.purchaseFitnessPrograms),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: l10n.programs, icon: const Icon(Icons.fitness_center)),
              Tab(text: l10n.trainingPlans, icon: const Icon(Icons.assignment)),
              Tab(text: l10n.workouts, icon: const Icon(Icons.timer)),
              Tab(text: l10n.trackingModules, icon: const Icon(Icons.track_changes)),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: vm,
          builder: (context, _) {
            return TabBarView(
              children: [
                // TAB 1: Fitness Programs (rpc_filter_fit_programs)
                _buildProgramsTab(context, l10n, vm),

                // TAB 2: Standalone Training Plans (rpc_filter_fit_plans)
                _buildTrainingPlansTab(context, l10n, vm),

                // TAB 3: Sample & Standalone Workouts (rpc_filter_workouts)
                _buildWorkoutsTab(context, l10n, vm),

                // TAB 4: Tracking Modules
                _buildTrackingModulesTab(context, l10n, vm),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProgramsTab(
    BuildContext context,
    AppLocalizations l10n,
    PurchaseFitnessDiscoveryViewModel vm,
  ) {
    return Column(
      children: [
        DiscoveryFilterBar(
          viewModel: vm,
          tabIndex: 0,
          onOpenFilterSheet: () => _openFilterSheet(0),
        ),
        Expanded(
          child: vm.isLoadingPrograms
              ? const Center(child: CircularProgressIndicator())
              : vm.programs.isEmpty
                  ? DiscoveryEmptyState(
                      defaultEmptyMessage: l10n.noProgramsFound,
                      hasError: vm.programsError != null,
                      errorDetail: vm.programsError,
                      hasSafetyFilters: vm.hasSafetyFilters,
                      hasPreferenceFilters: vm.hasPreferenceFilters,
                      onRetry: () => vm.refreshFilteredCatalogs(),
                      onAdjustFilters: () => _openFilterSheet(0),
                      onClearPreferences: () => vm.clearPreferenceFilters(),
                    )
                  : ListView.builder(
                      itemCount: vm.programs.length + (vm.hasMorePrograms ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == vm.programs.length) {
                          return DiscoveryLoadMoreButton(
                            isLoadingMore: vm.isLoadingMorePrograms,
                            onPressed: () => vm.loadMorePrograms(),
                          );
                        }
                        final program = vm.programs[index];
                        return DiscoveryProgramCard(
                          program: program,
                          onRedeem: () => _showRedeemDialog(
                            context,
                            program.name,
                            itemType: 'cat_fit_programs',
                            itemId: program.id,
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildTrainingPlansTab(
    BuildContext context,
    AppLocalizations l10n,
    PurchaseFitnessDiscoveryViewModel vm,
  ) {
    return Column(
      children: [
        DiscoveryFilterBar(
          viewModel: vm,
          tabIndex: 1,
          onOpenFilterSheet: () => _openFilterSheet(1),
        ),
        Expanded(
          child: vm.isLoadingPlans
              ? const Center(child: CircularProgressIndicator())
              : vm.trainingPlans.isEmpty
                  ? DiscoveryEmptyState(
                      defaultEmptyMessage: l10n.noTrainingPlansFound,
                      hasError: vm.plansError != null,
                      errorDetail: vm.plansError,
                      hasSafetyFilters: vm.hasSafetyFilters,
                      hasPreferenceFilters: vm.hasPreferenceFilters,
                      onRetry: () => vm.refreshFilteredCatalogs(),
                      onAdjustFilters: () => _openFilterSheet(1),
                      onClearPreferences: () => vm.clearPreferenceFilters(),
                    )
                  : ListView.builder(
                      itemCount: vm.trainingPlans.length + (vm.hasMorePlans ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == vm.trainingPlans.length) {
                          return DiscoveryLoadMoreButton(
                            isLoadingMore: vm.isLoadingMorePlans,
                            onPressed: () => vm.loadMorePlans(),
                          );
                        }
                        final plan = vm.trainingPlans[index];
                        return DiscoveryTrainingPlanCard(
                          plan: plan,
                          onRedeem: () => _showRedeemDialog(
                            context,
                            plan.planName,
                            itemType: 'cat_fit_training_plans',
                            itemId: plan.trainingPlanId,
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildWorkoutsTab(
    BuildContext context,
    AppLocalizations l10n,
    PurchaseFitnessDiscoveryViewModel vm,
  ) {
    return Column(
      children: [
        DiscoveryFilterBar(
          viewModel: vm,
          tabIndex: 2,
          onOpenFilterSheet: () => _openFilterSheet(2),
        ),
        Expanded(
          child: vm.isLoadingWorkouts
              ? const Center(child: CircularProgressIndicator())
              : vm.workouts.isEmpty
                  ? DiscoveryEmptyState(
                      defaultEmptyMessage: l10n.noWorkoutsFound,
                      hasError: vm.workoutsError != null,
                      errorDetail: vm.workoutsError,
                      hasSafetyFilters: vm.hasSafetyFilters,
                      hasPreferenceFilters: vm.hasPreferenceFilters,
                      onRetry: () => vm.refreshFilteredCatalogs(),
                      onAdjustFilters: () => _openFilterSheet(2),
                      onClearPreferences: () => vm.clearPreferenceFilters(),
                    )
                  : ListView.builder(
                      itemCount: vm.workouts.length + (vm.hasMoreWorkouts ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == vm.workouts.length) {
                          return DiscoveryLoadMoreButton(
                            isLoadingMore: vm.isLoadingMoreWorkouts,
                            onPressed: () => vm.loadMoreWorkouts(),
                          );
                        }
                        final workout = vm.workouts[index];
                        return DiscoveryWorkoutCard(
                          workout: workout,
                          onRedeem: () => _showRedeemDialog(
                            context,
                            workout.name,
                            itemType: 'cat_fit_workouts',
                            itemId: workout.workoutId,
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildTrackingModulesTab(
    BuildContext context,
    AppLocalizations l10n,
    PurchaseFitnessDiscoveryViewModel vm,
  ) {
    if (vm.isLoadingModules) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.trackingModules.isEmpty) {
      return Center(child: Text(l10n.noTrackingModules));
    }
    return ListView.builder(
      itemCount: vm.trackingModules.length,
      itemBuilder: (context, index) {
        final module = vm.trackingModules[index];
        return DiscoveryTrackingModuleCard(
          module: module,
          onRedeem: () => _showRedeemDialog(
            context,
            module.translatedName,
            itemType: 'catalog_tracking_modules',
            itemId: module.id,
          ),
        );
      },
    );
  }

  // --- LEGACY CLIENT-SIDE DROPDOWN FILTERS (Commented out per Rule 16; replaced by v6.1 RPC filters) ---
  // Future<void> _fetchCatalogData() async {
  //   setState(() {
  //     _isLoadingModules = true;
  //     _isLoadingPrograms = true;
  //     _isLoadingTrainingPlans = true;
  //     _isLoadingWorkouts = true;
  //   });
  //   try {
  //     final repo = SupabaseSyncRepository();
  //     final locale = Localizations.localeOf(context).languageCode;
  //
  //     List<CatalogFitnessProgram> progs = [];
  //     try {
  //       progs = await repo.fetchFitnessPrograms(locale);
  //     } catch (e) {
  //       debugPrint('Error fetching catalog fitness programs: $e');
  //     }
  //
  //     List<CatalogTrackingModule> mods = [];
  //     try {
  //       mods = await repo.fetchCatalogTrackingModules(locale);
  //     } catch (e) {
  //       debugPrint('Error fetching catalog tracking modules: $e');
  //     }
  //
  //     List<UserTrainingPlan> plans = [];
  //     try {
  //       plans = await repo.fetchCatalogTrainingPlans(locale);
  //     } catch (e) {
  //       debugPrint('Error fetching catalog training plans: $e');
  //     }
  //
  //     List<UserWorkout> wks = [];
  //     try {
  //       wks = await repo.fetchCatalogWorkouts(locale);
  //     } catch (e) {
  //       debugPrint('Error fetching catalog workouts: $e');
  //     }
  //
  //     if (mounted) {
  //       setState(() {
  //         final availProgs = progs.where((p) => p.catalogStatus == CatalogStatus.available).toList();
  //         _catalogFitnessPrograms = availProgs.isNotEmpty ? availProgs : progs;
  //
  //         final availMods = mods.where((m) => m.catalogStatus == CatalogStatus.available).toList();
  //         _catalogUserTrackingModules = availMods.isNotEmpty ? availMods : mods;
  //
  //         _catalogTrainingPlans = plans;
  //         _catalogWorkouts = wks;
  //       });
  //     }
  //   } catch (e) {
  //     debugPrint('Error fetching catalog data: $e');
  //   } finally {
  //     if (mounted) {
  //       setState(() {
  //         _isLoadingModules = false;
  //         _isLoadingPrograms = false;
  //         _isLoadingTrainingPlans = false;
  //         _isLoadingWorkouts = false;
  //       });
  //     }
  //   }
  // }
  //
  // Widget _buildFilters(
  //   BuildContext context,
  //   AppLocalizations l10n,
  //   List<String> categories,
  //   List<String> locations,
  //   List<String> equipment,
  //   List<String> workoutTypes,
  //   List<String> bodyParts,
  //   List<String> difficulties,
  //   Map<int, String> categoryNames,
  // ) {
  //   final categoryLabels = categoryNames.map((key, value) => MapEntry(key.toString(), value));
  //
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     padding: const EdgeInsets.all(8.0),
  //     child: Row(
  //       children: [
  //         _buildDropdownFilter(context, l10n.filterByCategory, _selectedCategory, (val) => setState(() => _selectedCategory = val), categories, categoryLabels),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByLocation, _selectedLocation, (val) => setState(() => _selectedLocation = val), locations),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByEquipment, _selectedEquipment, (val) => setState(() => _selectedEquipment = val), equipment),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByWorkoutType, _selectedWorkoutType, (val) => setState(() => _selectedWorkoutType = val), workoutTypes),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByBodyPart, _selectedBodyPart, (val) => setState(() => _selectedBodyPart = val), bodyParts),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByDifficulty, _selectedDifficulty, (val) => setState(() => _selectedDifficulty = val), difficulties),
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildPlanFilters(
  //   BuildContext context,
  //   AppLocalizations l10n,
  //   List<String> difficulties,
  //   List<String> equipment,
  // ) {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     padding: const EdgeInsets.all(8.0),
  //     child: Row(
  //       children: [
  //         _buildDropdownFilter(context, l10n.filterByDifficulty, _selectedPlanDifficulty, (val) => setState(() => _selectedPlanDifficulty = val), difficulties),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByEquipment, _selectedPlanEquipment, (val) => setState(() => _selectedPlanEquipment = val), equipment),
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildWorkoutFilters(
  //   BuildContext context,
  //   AppLocalizations l10n,
  //   List<String> goals,
  //   List<String> difficulties,
  //   List<String> equipment,
  // ) {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     padding: const EdgeInsets.all(8.0),
  //     child: Row(
  //       children: [
  //         _buildDropdownFilter(context, l10n.filterByGoal, _selectedWorkoutGoal, (val) => setState(() => _selectedWorkoutGoal = val), goals),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByDifficulty, _selectedWorkoutDifficulty, (val) => setState(() => _selectedWorkoutDifficulty = val), difficulties),
  //         const SizedBox(width: 8),
  //         _buildDropdownFilter(context, l10n.filterByEquipment, _selectedWorkoutEquipment, (val) => setState(() => _selectedWorkoutEquipment = val), equipment),
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildDropdownFilter(
  //   BuildContext context,
  //   String label,
  //   String? value,
  //   ValueChanged<String?> onChanged,
  //   List<String> options, [
  //   Map<String, String>? optionLabels,
  // ]) {
  //   if (options.isEmpty) return const SizedBox.shrink();
  //   final l10n = AppLocalizations.of(context)!;
  //
  //   return DropdownButton<String>(
  //     hint: Text(label),
  //     value: value,
  //     items: [
  //       DropdownMenuItem<String>(
  //         value: null,
  //         child: Text('${l10n.all} $label'),
  //       ),
  //       ...options.map((opt) => DropdownMenuItem(
  //         value: opt,
  //         child: Text(optionLabels?[opt] ?? opt),
  //       ))
  //     ],
  //     onChanged: onChanged,
  //   );
  // }

  Future<void> _showRedeemDialog(
    BuildContext context,
    String itemName, {
    String? itemType,
    int? itemId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final storage = context.read<LocalStorageService>();
    final fitnessRepo = context.read<FitnessRepository>();
    final emailController = TextEditingController();
    final codeController = TextEditingController();
    bool isRedeeming = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setState) {
            return AlertDialog(
              title: Text('${l10n.redeem} $itemName'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.activateProgramSubtitle),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: l10n.emailAddress,
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: codeController,
                    decoration: InputDecoration(
                      labelText: l10n.activationCode,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isRedeeming ? null : () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.cancel),
                ),
                ElevatedButton(
                  onPressed: isRedeeming
                      ? null
                      : () async {
                          final cleanEmail = emailController.text.trim();
                          final cleanCode = codeController.text.trim();
                          if (cleanEmail.isEmpty || cleanCode.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.pleaseFillAllFields)),
                            );
                            return;
                          }
                          setState(() => isRedeeming = true);
                          try {
                            SupabaseClient? supabase;
                            try {
                              supabase = Supabase.instance.client;
                            } catch (_) {}

                            Map<String, dynamic>? codeRecord;
                            if (supabase != null) {
                              final res = await supabase
                                  .from('activation_codes')
                                  .select()
                                  .eq('code', cleanCode)
                                  .eq('recipient_email', cleanEmail)
                                  .maybeSingle();
                              codeRecord = res != null ? Map<String, dynamic>.from(res) : null;

                              if (codeRecord == null) {
                                throw Exception(l10n.invalidCodeOrEmail);
                              }

                              final status = codeRecord['status'] as String?;
                              if (status != 'pending' && status != 'redeemed') {
                                throw Exception(l10n.codeAlreadyRedeemed);
                              }

                              if (status == 'pending') {
                                final rpcResponse = await supabase.rpc(
                                  'test_redeem_code',
                                  params: {
                                    'p_code': cleanCode,
                                    'p_email': cleanEmail,
                                  },
                                );
                                final isSuccess =
                                    rpcResponse != null && rpcResponse['success'] == true;
                                if (!isSuccess) {
                                  throw Exception(
                                    rpcResponse?['message'] ?? l10n.failedToRedeemCode,
                                  );
                                }
                              }
                            }

                            final resolvedType =
                                (codeRecord?['item_type'] as String?) ?? itemType ?? '';
                            final resolvedId =
                                int.tryParse(codeRecord?['item_id']?.toString() ?? '') ??
                                    itemId;

                            final repo = widget.syncRepository ?? SupabaseSyncRepository();
                            final mediaService =
                                widget.mediaDownloadService ?? MediaDownloadService();

                            if (resolvedType == 'training_plans' ||
                                resolvedType == 'cat_fit_training_plans' ||
                                itemType == 'cat_fit_training_plans') {
                              if (resolvedId != null) {
                                final planBundle =
                                    await repo.downloadStandaloneTrainingPlan(resolvedId);
                                final mediaResult =
                                    await mediaService.downloadTrainingPlanMedia(
                                  planId: resolvedId,
                                  planBundle: planBundle,
                                );
                                final updatedPlanBundle = mediaResult.updatedRelatedTables;
                                await storage.saveStandaloneTrainingPlan(
                                  resolvedId,
                                  updatedPlanBundle,
                                );
                                await fitnessRepo.saveStandaloneTrainingPlan(
                                  resolvedId,
                                  updatedPlanBundle,
                                );
                                final planMap =
                                    updatedPlanBundle['training_plan'] as Map<String, dynamic>?;
                                final acquisitionType =
                                    codeRecord?['acquisition_type'] as String? ?? 'purchased';
                                final planSummary = LocalStorageService.buildTrainingPlanBoxRecord({
                                  'id': resolvedId,
                                  'training_plan_id': resolvedId,
                                  'dimension': 'fitness',
                                  'dimension_id': 2,
                                  'plan_name': planMap?['plan_name'] ?? 'Training Plan',
                                  'summary': planMap?['summary'] ?? '',
                                  'training_modalities':
                                      planMap?['training_modalities'] ?? const <String>[],
                                  'difficulty_level': planMap?['difficulty_level'] ?? '',
                                  'primary_goals': planMap?['primary_goals'] ?? const <String>[],
                                  'execution_status': 'Draft',
                                  'acquisition_type': acquisitionType,
                                  'start_date': formatDateYmd(DateTime.now()),
                                  'duration_weeks_min': planMap?['duration_weeks_min'],
                                  'final_date': null,
                                });
                                await storage.saveMyTrainingPlan(
                                  resolvedId.toString(),
                                  planSummary,
                                );
                                await fitnessRepo.saveMyTrainingPlan(
                                  resolvedId.toString(),
                                  planSummary,
                                );
                              }
                            } else if (resolvedType == 'workouts' ||
                                resolvedType == 'cat_fit_workouts' ||
                                itemType == 'cat_fit_workouts') {
                              if (resolvedId != null) {
                                final workoutBundle =
                                    await repo.downloadFreeSampleWorkout(resolvedId);
                                final mediaResult = await mediaService.downloadWorkoutMedia(
                                  workoutId: resolvedId,
                                  workoutBundle: workoutBundle,
                                );
                                final updatedWorkoutBundle = mediaResult.updatedRelatedTables;
                                await storage.saveSampleWorkout(
                                  resolvedId,
                                  updatedWorkoutBundle,
                                );
                                await fitnessRepo.saveSampleWorkout(
                                  resolvedId,
                                  updatedWorkoutBundle,
                                );
                                final workoutMap =
                                    updatedWorkoutBundle['workout'] as Map<String, dynamic>?;
                                final acquisitionType =
                                    codeRecord?['acquisition_type'] as String? ??
                                        (workoutMap?['is_free_sample'] == true
                                            ? 'sample'
                                            : 'purchased');
                                final workoutSummary = LocalStorageService.buildWorkoutBoxRecord({
                                  'id': resolvedId,
                                  'workout_id': resolvedId,
                                  'dimension': 'fitness',
                                  'dimension_id': 2,
                                  'workout_name': workoutMap?['workout_name'] ??
                                      workoutMap?['name'] ??
                                      'Workout',
                                  'summary': workoutMap?['summary'] ?? '',
                                  'training_modalities':
                                      workoutMap?['training_modalities'] ?? const <String>[],
                                  'difficulty_level': workoutMap?['difficulty_level'] ?? 'beginner',
                                  'primary_goals': workoutMap?['primary_goals'] ?? const <String>[],
                                  'execution_status': 'Draft',
                                  'acquisition_type': acquisitionType,
                                  'start_date': formatDateYmd(DateTime.now()),
                                  'estimated_duration_minutes':
                                      workoutMap?['estimated_duration_minutes'],
                                  'final_date': null,
                                });
                                await storage.saveMyWorkout(
                                  resolvedId.toString(),
                                  workoutSummary,
                                );
                                await fitnessRepo.saveMyWorkout(
                                  resolvedId.toString(),
                                  workoutSummary,
                                );
                              }
                            } else if (resolvedType == 'catalog_fitness_programs' ||
                                resolvedType == 'fitness_programs' ||
                                resolvedType == 'cat_fit_programs' ||
                                itemType == 'cat_fit_programs') {
                              if (resolvedId != null) {
                                final rawMap = await repo
                                    .fetchSingleFitnessProgramRaw(resolvedId.toString());
                                if (rawMap != null) {
                                  final userProgram = UserFitnessProgram.fromRaw(
                                    rawMap,
                                    acquisitionType:
                                        codeRecord?['acquisition_type'] as String? ??
                                            'purchased',
                                    executionStatus: 'Draft',
                                    startDate: DateTime.now(),
                                  );
                                  await storage.saveUserFitnessProgram(userProgram);
                                  final relatedTables = await repo
                                      .downloadCompleteFitnessProgramData(resolvedId);
                                  final mediaResult =
                                      await mediaService.downloadProgramMedia(
                                    programId: resolvedId.toString(),
                                    programData: userProgram.toJson(),
                                    relatedTables: relatedTables,
                                  );
                                  await storage.saveProgramBundle(
                                    resolvedId.toString(),
                                    programData: mediaResult.updatedProgramData,
                                    relatedTables: mediaResult.updatedRelatedTables,
                                  );
                                  final currentRaw = storage.getRawFitnessPrograms();
                                  final updatedRaw = currentRaw
                                      .where((p) => p['id'].toString() != resolvedId.toString())
                                      .toList()
                                    ..add(rawMap);
                                  await fitnessRepo.saveRawFitnessPrograms(updatedRaw);
                                }
                              }
                            } else {
                              await repo.redeemCode(cleanCode, cleanEmail);
                            }

                            if (context.mounted) {
                              Navigator.of(dialogContext).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.contentUnlockedSuccess),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          } catch (e) {
                            if (dialogContext.mounted) {
                              setState(() => isRedeeming = false);
                            }
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text(e.toString().replaceAll('Exception: ', '')),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        },
                  child: isRedeeming
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.redeem),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
