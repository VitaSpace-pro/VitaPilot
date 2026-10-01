import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/vita_fitness/viewmodels/vita_fitness_viewmodel.dart';
import 'package:vita_pilot/domain/models/fitness_program_tags_ext.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/domain/models/catalog_tracking_module.dart';
import 'package:vita_pilot/domain/models/catalog_status.dart';

class PurchaseFitnessProgramsScreen extends StatefulWidget {
  const PurchaseFitnessProgramsScreen({super.key});

  @override
  State<PurchaseFitnessProgramsScreen> createState() => _PurchaseFitnessProgramsScreenState();
}

class _PurchaseFitnessProgramsScreenState extends State<PurchaseFitnessProgramsScreen> {
  String? _selectedCategory;
  String? _selectedLocation;
  String? _selectedEquipment;
  String? _selectedWorkoutType;
  String? _selectedBodyPart;
  String? _selectedDifficulty;

  List<CatalogTrackingModule>? _catalogUserTrackingModules;
  bool _isLoadingModules = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VitaFitnessViewModel>().fetchCategoryNames();
      _fetchUserTrackingModules();
    });
  }

  Future<void> _fetchUserTrackingModules() async {
    setState(() => _isLoadingModules = true);
    try {
      final repo = SupabaseSyncRepository();
      final locale = Localizations.localeOf(context).languageCode;
      final modules = await repo.fetchCatalogTrackingModules(locale);
      setState(() => _catalogUserTrackingModules = modules.where((m) => m.catalogStatus == CatalogStatus.available).toList());
    } catch (e) {
      debugPrint('Error fetching catalog modules: $e');
    } finally {
      if (mounted) setState(() => _isLoadingModules = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<VitaFitnessViewModel>();
    final allPrograms = viewModel.availablePrograms;

    final filteredPrograms = allPrograms.where((p) {
      if (_selectedCategory != null && p.categoryId.toString() != _selectedCategory) return false;
      if (_selectedDifficulty != null && p.level != _selectedDifficulty) return false;
      
      final tags = p.uniqueTags;
      
      if (_selectedLocation != null && !tags.any((t) => t.type == 'Location' && t.name == _selectedLocation)) return false;
      if (_selectedEquipment != null && !tags.any((t) => t.type == 'Equipment' && t.name == _selectedEquipment)) return false;
      if (_selectedWorkoutType != null && !tags.any((t) => t.type == 'WorkoutType' && t.name == _selectedWorkoutType)) return false;
      if (_selectedBodyPart != null && !tags.any((t) => t.type == 'BodyPart' && t.name == _selectedBodyPart)) return false;
      
      return true;
    }).toList();

    // Dynamically generate filter options
    final categories = allPrograms.map((p) => p.categoryId.toString()).toSet().toList();
    final difficulties = allPrograms.map((p) => p.level).toSet().toList();
    
    final allTags = allPrograms.expand((p) => p.uniqueTags).toList();
    final locations = allTags.where((t) => t.type == 'Location').map((t) => t.name).toSet().toList();
    final equipment = allTags.where((t) => t.type == 'Equipment').map((t) => t.name).toSet().toList();
    final workoutTypes = allTags.where((t) => t.type == 'WorkoutType').map((t) => t.name).toSet().toList();
    final bodyParts = allTags.where((t) => t.type == 'BodyPart').map((t) => t.name).toSet().toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.purchaseFitnessPrograms),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Programs', icon: Icon(Icons.fitness_center)),
              Tab(text: 'Tracking Modules', icon: Icon(Icons.track_changes)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // TAB 1: Programs
            Column(
              children: [
                _buildFilters(context, l10n, categories, locations, equipment, workoutTypes, bodyParts, difficulties, viewModel.categoryNames),
                Expanded(
                  child: filteredPrograms.isEmpty 
                    ? Center(child: Text(l10n.noProgramsFound))
                    : ListView.builder(
                        itemCount: filteredPrograms.length,
                        itemBuilder: (context, index) {
                          final program = filteredPrograms[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: ListTile(
                              leading: program.media?.url != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        program.media!.url,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) =>
                                            const Icon(Icons.broken_image, size: 40),
                                      ),
                                    )
                                  : const Icon(Icons.fitness_center, size: 40),
                              title: Text(program.name),
                              subtitle: Text(program.mainGoal),
                              trailing: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Purchase flow coming soon')),
                                  );
                                },
                                child: const Text('Add'),
                              ),
                            ),
                          );
                        },
                    ),
                ),
              ],
            ),
            
            // TAB 2: Tracking Modules
            _isLoadingModules 
              ? const Center(child: CircularProgressIndicator())
              : _catalogUserTrackingModules == null || _catalogUserTrackingModules!.isEmpty
                ? const Center(child: Text('No tracking modules available'))
                : ListView.builder(
                    itemCount: _catalogUserTrackingModules!.length,
                    itemBuilder: (context, index) {
                      final module = _catalogUserTrackingModules![index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              module.thumbnailUrl != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        module.thumbnailUrl!,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) =>
                                            const Icon(Icons.track_changes, size: 40),
                                      ),
                                    )
                                  : const Icon(Icons.track_changes, size: 40),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(module.translatedName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    Text(module.translatedDescription, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[700])),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('\$${module.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                                  const SizedBox(height: 4),
                                  ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Purchase flow coming soon')),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                      minimumSize: const Size(60, 30),
                                    ),
                                    child: const Text('Buy'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters(
    BuildContext context, 
    AppLocalizations l10n,
    List<String> categories,
    List<String> locations,
    List<String> equipment,
    List<String> workoutTypes,
    List<String> bodyParts,
    List<String> difficulties,
    Map<int, String> categoryNames,
  ) {
    // Convert int keys to String keys for the dropdown mapping
    final categoryLabels = categoryNames.map((key, value) => MapEntry(key.toString(), value));

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          _buildDropdownFilter(l10n.filterByCategory, _selectedCategory, (val) => setState(() => _selectedCategory = val), categories, categoryLabels),
          const SizedBox(width: 8),
          _buildDropdownFilter(l10n.filterByLocation, _selectedLocation, (val) => setState(() => _selectedLocation = val), locations),
          const SizedBox(width: 8),
          _buildDropdownFilter(l10n.filterByEquipment, _selectedEquipment, (val) => setState(() => _selectedEquipment = val), equipment),
          const SizedBox(width: 8),
          _buildDropdownFilter(l10n.filterByWorkoutType, _selectedWorkoutType, (val) => setState(() => _selectedWorkoutType = val), workoutTypes),
          const SizedBox(width: 8),
          _buildDropdownFilter(l10n.filterByBodyPart, _selectedBodyPart, (val) => setState(() => _selectedBodyPart = val), bodyParts),
          const SizedBox(width: 8),
          _buildDropdownFilter(l10n.filterByDifficulty, _selectedDifficulty, (val) => setState(() => _selectedDifficulty = val), difficulties),
        ],
      ),
    );
  }

  Widget _buildDropdownFilter(String label, String? value, ValueChanged<String?> onChanged, List<String> options, [Map<String, String>? optionLabels]) {
    if (options.isEmpty) return const SizedBox.shrink();
    
    return DropdownButton<String>(
      hint: Text(label),
      value: value,
      items: [
        DropdownMenuItem<String>(
          value: null,
          child: Text('All $label'),
        ),
        ...options.map((opt) => DropdownMenuItem(
          value: opt,
          child: Text(optionLabels?[opt] ?? opt),
        ))
      ],
      onChanged: onChanged,
    );
  }
}
