import 'package:flutter/material.dart';
import 'package:life_system/domain/constants/discovery_filter_vocabularies.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_l10n.dart';

/// Result returned when the user applies filters from [DiscoveryFilterSheet].
class DiscoveryFilterSheetResult {
  final DiscoveryProfile profile;
  final int? maxWorkoutMinutes;
  final bool freeSamplesOnly;

  const DiscoveryFilterSheetResult({
    required this.profile,
    required this.maxWorkoutMinutes,
    required this.freeSamplesOnly,
  });
}

enum _EquipmentFilterMode { any, bodyweightOnly, owned }

/// Simple Phase 1 modal bottom sheet for v6.1 Discovery & Health-Screening filters.
class DiscoveryFilterSheet extends StatefulWidget {
  final DiscoveryProfile initialProfile;
  final int? initialMaxWorkoutMinutes;
  final bool initialFreeSamplesOnly;
  final bool showWorkoutFilters;

  const DiscoveryFilterSheet({
    super.key,
    required this.initialProfile,
    this.initialMaxWorkoutMinutes,
    this.initialFreeSamplesOnly = true,
    this.showWorkoutFilters = false,
  });

  @override
  State<DiscoveryFilterSheet> createState() => _DiscoveryFilterSheetState();
}

class _DiscoveryFilterSheetState extends State<DiscoveryFilterSheet> {
  late Set<String> _goals;
  late Set<String> _modalities;
  late Set<String> _levels;
  late Set<String> _environments;
  late _EquipmentFilterMode _equipmentMode;
  late Set<String> _ownedEquipment;
  String? _sex;
  late TextEditingController _ageController;
  late Set<String> _parqYes;
  late Set<String> _conditions;
  late Set<String> _injuries;
  late bool _pregnant;
  late bool _postpartum;
  late bool _lowImpactOnly;

  int? _maxWorkoutMinutes;
  late bool _freeSamplesOnly;

  String _goalQuery = '';
  String _modalityQuery = '';
  late TextEditingController _modalitySearchController;

  @override
  void initState() {
    super.initState();
    _loadFrom(
      widget.initialProfile,
      widget.initialMaxWorkoutMinutes,
      widget.initialFreeSamplesOnly,
    );
    _ageController = TextEditingController(
      text: widget.initialProfile.age?.toString() ?? '',
    );
    _modalitySearchController = TextEditingController();
  }

  void _loadFrom(DiscoveryProfile p, int? maxMinutes, bool freeOnly) {
    _goals = p.goals.toSet();
    _modalities = p.modalities.toSet();
    _levels = p.levels.toSet();
    _environments = p.environments.toSet();
    if (p.equipment == null) {
      _equipmentMode = _EquipmentFilterMode.any;
      _ownedEquipment = <String>{};
    } else if (p.equipment!.isEmpty) {
      _equipmentMode = _EquipmentFilterMode.bodyweightOnly;
      _ownedEquipment = <String>{};
    } else {
      _equipmentMode = _EquipmentFilterMode.owned;
      _ownedEquipment = p.equipment!.toSet();
    }
    _sex = p.sex;
    _parqYes = p.parqYes.toSet();
    _conditions = p.conditions.toSet();
    _injuries = p.injuries.toSet();
    _pregnant = p.pregnant;
    _postpartum = p.postpartum;
    _lowImpactOnly = p.lowImpactOnly;
    _maxWorkoutMinutes = maxMinutes;
    _freeSamplesOnly = freeOnly;
  }

  @override
  void dispose() {
    _ageController.dispose();
    _modalitySearchController.dispose();
    super.dispose();
  }

  bool get _needsPhysicianClearance => _parqYes.any(
        DiscoveryFilterVocabularies.parqClearanceAlertItems.contains,
      );

  DiscoveryProfile _buildProfile() {
    final parsedAge = int.tryParse(_ageController.text.trim());
    final validAge = (parsedAge != null && parsedAge >= 10 && parsedAge <= 100)
        ? parsedAge
        : null;

    List<String>? equipmentParam;
    switch (_equipmentMode) {
      case _EquipmentFilterMode.any:
        equipmentParam = null;
        break;
      case _EquipmentFilterMode.bodyweightOnly:
        equipmentParam = const [];
        break;
      case _EquipmentFilterMode.owned:
        equipmentParam = _ownedEquipment.toList();
        break;
    }

    return DiscoveryProfile(
      goals: _goals.toList(),
      modalities: _modalities.toList(),
      levels: _levels.toList(),
      environments: _environments.toList(),
      equipment: equipmentParam,
      sex: _sex,
      age: validAge,
      parqYes: _parqYes.toList(),
      conditions: _conditions.toList(),
      injuries: _injuries.toList(),
      pregnant: _pregnant,
      postpartum: _postpartum,
      lowImpactOnly: _lowImpactOnly,
    );
  }

  void _resetAll() {
    setState(() {
      _loadFrom(const DiscoveryProfile(), null, true);
      _ageController.clear();
      _goalQuery = '';
      _modalityQuery = '';
      _modalitySearchController.clear();
    });
  }

  void _toggleInSet(Set<String> set, String value, bool selected) {
    setState(() {
      if (selected) {
        set.add(value);
      } else {
        set.remove(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final filteredGoals = DiscoveryFilterVocabularies.primaryGoals.where((g) {
      if (_goalQuery.trim().isEmpty) return true;
      final label = DiscoveryFilterL10n.goalLabel(l10n, g).toLowerCase();
      return label.contains(_goalQuery.trim().toLowerCase());
    }).toList();

    final filteredModalities = DiscoveryFilterVocabularies.sportsModalities.where((m) {
      if (_modalityQuery.trim().isEmpty) return true;
      final label = DiscoveryFilterL10n.modalityLabel(l10n, m).toLowerCase();
      return label.contains(_modalityQuery.trim().toLowerCase());
    }).toList();

    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.88,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.dfFiltersTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  key: const Key('discovery_filter_sheet_list'),
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  children: [
                    // SECTION 1: PREFERENCES
                    _sectionHeading(theme, l10n.dfSectionPreferences),
                    const SizedBox(height: 8),

                    // 1. Your Goal (Primary Goals - searchable expansion tile)
                    ExpansionTile(
                      key: const Key('filter_section_goals'),
                      tilePadding: EdgeInsets.zero,
                      title: Text(
                        _goals.isEmpty
                            ? l10n.dfPrimaryGoals
                            : '${l10n.dfPrimaryGoals} (${_goals.length})',
                        style: theme.textTheme.titleSmall,
                      ),
                      children: [
                        TextField(
                          decoration: InputDecoration(
                            hintText: l10n.dfSearchGoals,
                            prefixIcon: const Icon(Icons.search),
                            border: const OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (val) => setState(() => _goalQuery = val),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: filteredGoals.map((goal) {
                              return FilterChip(
                                label: Text(DiscoveryFilterL10n.goalLabel(l10n, goal)),
                                selected: _goals.contains(goal),
                                onSelected: (sel) => _toggleInSet(_goals, goal, sel),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // 2. Training Modalities (collapsible + searchable)
                    ExpansionTile(
                      key: const Key('filter_section_modalities'),
                      tilePadding: EdgeInsets.zero,
                      title: Text(
                        _modalities.isEmpty
                            ? l10n.dfTrainingTypes
                            : '${l10n.dfTrainingTypes} (${_modalities.length})',
                        style: theme.textTheme.titleSmall,
                      ),
                      children: [
                        TextField(
                          key: const Key('search_modalities_field'),
                          controller: _modalitySearchController,
                          decoration: InputDecoration(
                            hintText: l10n.dfSearchModalities,
                            prefixIcon: const Icon(Icons.search),
                            border: const OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (val) => setState(() => _modalityQuery = val),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: filteredModalities.map((mod) {
                              return FilterChip(
                                label: Text(DiscoveryFilterL10n.modalityLabel(l10n, mod)),
                                selected: _modalities.contains(mod),
                                onSelected: (sel) => _toggleInSet(_modalities, mod, sel),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // 3. Difficulty Level
                    Text(
                      l10n.dfDifficultyLevel,
                      key: const Key('filter_section_difficulty'),
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: DiscoveryFilterVocabularies.difficultyLevels.map((lvl) {
                        return FilterChip(
                          label: Text(DiscoveryFilterL10n.levelLabel(l10n, lvl)),
                          selected: _levels.contains(lvl),
                          onSelected: (sel) => _toggleInSet(_levels, lvl, sel),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // 4. Training Environment
                    Text(
                      l10n.dfEnvironment,
                      key: const Key('filter_section_environment'),
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: DiscoveryFilterVocabularies.environments.map((env) {
                        return FilterChip(
                          label: Text(DiscoveryFilterL10n.environmentLabel(l10n, env)),
                          selected: _environments.contains(env),
                          onSelected: (sel) => _toggleInSet(_environments, env, sel),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // 5. Equipment Required (3 modes)
                    Text(
                      l10n.dfEquipment,
                      key: const Key('filter_section_equipment'),
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.dfEquipmentAny),
                          selected: _equipmentMode == _EquipmentFilterMode.any,
                          onSelected: (_) => setState(() {
                            _equipmentMode = _EquipmentFilterMode.any;
                          }),
                        ),
                        ChoiceChip(
                          key: const Key('equipment_bodyweight_only_chip'),
                          label: Text(l10n.dfEquipmentBodyweightOnly),
                          selected: _equipmentMode == _EquipmentFilterMode.bodyweightOnly,
                          onSelected: (_) => setState(() {
                            _equipmentMode = _EquipmentFilterMode.bodyweightOnly;
                          }),
                        ),
                        ChoiceChip(
                          label: Text(l10n.dfEquipmentOwned),
                          selected: _equipmentMode == _EquipmentFilterMode.owned,
                          onSelected: (_) => setState(() {
                            _equipmentMode = _EquipmentFilterMode.owned;
                          }),
                        ),
                      ],
                    ),
                    if (_equipmentMode == _EquipmentFilterMode.owned) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: DiscoveryFilterVocabularies.equipment.map((eq) {
                          return FilterChip(
                            label: Text(DiscoveryFilterL10n.equipmentLabel(l10n, eq)),
                            selected: _ownedEquipment.contains(eq),
                            onSelected: (sel) => _toggleInSet(_ownedEquipment, eq, sel),
                          );
                        }).toList(),
                      ),
                    ],

                    // 6. Workout-specific filters (shown after the 5 shared filters on Workouts tab)
                    if (widget.showWorkoutFilters) ...[
                      const SizedBox(height: 16),
                      // Free samples only toggle commented out: Workouts tab always queries free samples only.
                      // SwitchListTile(
                      //   contentPadding: EdgeInsets.zero,
                      //   title: Text(l10n.dfFreeSamplesOnly),
                      //   value: _freeSamplesOnly,
                      //   onChanged: (val) => setState(() => _freeSamplesOnly = val),
                      // ),
                      // const SizedBox(height: 4),
                      Text(l10n.dfMaxDuration, style: theme.textTheme.titleSmall),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          ChoiceChip(
                            label: Text(l10n.dfAnyDuration),
                            selected: _maxWorkoutMinutes == null,
                            onSelected: (_) => setState(() => _maxWorkoutMinutes = null),
                          ),
                          ...DiscoveryFilterVocabularies.workoutMaxMinutesPresets.map(
                            (mins) => ChoiceChip(
                              label: Text(l10n.dfUpToMinutes(mins)),
                              selected: _maxWorkoutMinutes == mins,
                              onSelected: (_) => setState(() => _maxWorkoutMinutes = mins),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const Divider(height: 28),

                    // SECTION 2: ABOUT YOU
                    _sectionHeading(theme, l10n.dfSectionAboutYou),
                    const SizedBox(height: 8),
                    Text(l10n.dfSexLabel, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.dfSexAny),
                          selected: _sex == null,
                          onSelected: (_) => setState(() => _sex = null),
                        ),
                        ...DiscoveryFilterVocabularies.sexOptions.map((s) {
                          return ChoiceChip(
                            label: Text(DiscoveryFilterL10n.sexLabel(l10n, s)),
                            selected: _sex == s,
                            onSelected: (_) => setState(() => _sex = s),
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.dfAgeLabel,
                        hintText: l10n.dfAgeHint,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),

                    const Divider(height: 28),

                    // SECTION 3: HEALTH & SAFETY SCREENING
                    _sectionHeading(theme, l10n.dfSectionHealthSafety),
                    const SizedBox(height: 8),
                    Card(
                      color: Colors.amber.shade50,
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info_outline, size: 18, color: Colors.amber),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                l10n.dfMedicalDisclaimer,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      key: const Key('filter_low_impact_switch'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.dfLowImpactOnly),
                      value: _lowImpactOnly,
                      onChanged: (val) => setState(() => _lowImpactOnly = val),
                    ),
                    SwitchListTile(
                      key: const Key('filter_pregnancy_switch'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.dfPregnancySafe),
                      value: _pregnant,
                      onChanged: (val) => setState(() => _pregnant = val),
                    ),
                    SwitchListTile(
                      key: const Key('filter_postpartum_switch'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.dfPostpartumSafe),
                      value: _postpartum,
                      onChanged: (val) => setState(() => _postpartum = val),
                    ),

                    const SizedBox(height: 12),
                    Text(l10n.dfInjuriesTitle, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: DiscoveryFilterVocabularies.injuryRegions.map((region) {
                        return FilterChip(
                          label: Text(DiscoveryFilterL10n.injuryLabel(l10n, region)),
                          selected: _injuries.contains(region),
                          onSelected: (sel) => _toggleInSet(_injuries, region, sel),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 16),
                    Text(l10n.dfClinicalTitle, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: DiscoveryFilterVocabularies.clinicalConditions.map((cond) {
                        return FilterChip(
                          label: Text(DiscoveryFilterL10n.clinicalLabel(l10n, cond)),
                          selected: _conditions.contains(cond),
                          onSelected: (sel) => _toggleInSet(_conditions, cond, sel),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 16),
                    Text(l10n.dfParqTitle, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(l10n.dfParqSubtitle, style: theme.textTheme.bodySmall),
                    const SizedBox(height: 6),
                    if (_needsPhysicianClearance)
                      Card(
                        key: const Key('parq_physician_clearance_warning'),
                        color: Colors.red.shade50,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.warning_amber, size: 18, color: Colors.red),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.dfPhysicianClearanceWarning,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: Colors.red.shade900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ...DiscoveryFilterVocabularies.parqItems.map((slug) {
                      return SwitchListTile(
                        key: Key('parq_switch_$slug'),
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          DiscoveryFilterL10n.parqLabel(l10n, slug),
                          style: theme.textTheme.bodySmall,
                        ),
                        value: _parqYes.contains(slug),
                        onChanged: (val) => _toggleInSet(_parqYes, slug, val),
                      );
                    }),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    TextButton(
                      onPressed: _resetAll,
                      child: Text(l10n.dfResetAll),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      key: const Key('apply_discovery_filters_button'),
                      onPressed: () {
                        Navigator.of(context).pop(
                          DiscoveryFilterSheetResult(
                            profile: _buildProfile(),
                            maxWorkoutMinutes: _maxWorkoutMinutes,
                            freeSamplesOnly: _freeSamplesOnly,
                          ),
                        );
                      },
                      child: Text(l10n.dfApplyFilters),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionHeading(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
