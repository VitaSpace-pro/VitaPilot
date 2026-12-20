import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/services/media_download_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/fitness_contract_mappers.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/l10n/app_localizations.dart';

enum ActivePlayerStage { preview, active, rest, completed }

/// Active Exercise Player Screen conforming to Flutter Work Plan v6
/// (T4 Multi-state player, T5 Timers, T7 Rest flow, T8 Safety banners, T10 Load resolution).
class ActiveExercise extends StatefulWidget {
  final ExerciseExecutionPayload? payload;
  final List<ExerciseExecutionPayload> exercises;
  final int initialIndex;
  final LocalStorageService? storageService;

  const ActiveExercise({
    super.key,
    this.payload,
    this.exercises = const [],
    this.initialIndex = 0,
    this.storageService,
  });

  @override
  State<ActiveExercise> createState() => _ActiveExerciseState();
}

class _ActiveExerciseState extends State<ActiveExercise> with WidgetsBindingObserver {
  late List<ExerciseExecutionPayload> _exercises;
  late int _currentExerciseIndex;

  ActivePlayerStage _stage = ActivePlayerStage.preview;
  int _currentSetIndex = 0;

  // Video controller
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  int _videoInitSeq = 0;

  // Safety notes
  List<UserSafetyNote> _safetyNotes = [];
  bool _stopAcknowledged = false;

  // Timers and clock-accurate timekeeping (T5)
  Timer? _ticker;
  DateTime? _targetEndTime;
  DateTime? _stopwatchStartTime;
  int _remainingSeconds = 0;
  int _elapsedStopwatchSeconds = 0;
  bool _isTimerRunning = false;
  bool _isTimerPaused = false;
  int _leadInCountdown = 0; // 3-2-1 lead-in for timed sets

  // Unilateral timed sets state
  int _unilateralSide = 1; // 1 = side 1, 2 = side 2
  bool _isPromptingSwitchSides = false;

  // Rest state (T7)
  int _restRemainingSeconds = 0;
  int _restInitialSeconds = 0;
  DateTime? _restTargetEndTime;

  // Settings
  late LocalStorageService _storageService;
  bool _initializedStorage = false;
  bool _autoStartNextSet = false;
  bool _soundVibration = true;
  String _userUnit = 'kg';
  double _plateIncrementKg = 2.5;

  ExerciseExecutionPayload get _currentPayload =>
      _exercises.isNotEmpty ? _exercises[_currentExerciseIndex] : widget.payload!;

  UserExercise? get _currentExercise => _currentPayload.exercise;
  UserWorkoutExercise get _currentWorkoutExercise => _currentPayload.workoutExercise;
  List<UserExerciseSet> get _currentSets => _currentPayload.sets;

  UserExerciseSet? get _currentSet {
    if (_currentSets.isNotEmpty && _currentSetIndex < _currentSets.length) {
      return _currentSets[_currentSetIndex];
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    if (widget.exercises.isNotEmpty) {
      _exercises = List.from(widget.exercises);
      _currentExerciseIndex = widget.initialIndex.clamp(0, _exercises.length - 1);
    } else if (widget.payload != null) {
      _exercises = [widget.payload!];
      _currentExerciseIndex = 0;
    } else {
      _exercises = [];
      _currentExerciseIndex = 0;
    }

    _initializeVideo();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initializedStorage) {
      _initializedStorage = true;
      if (widget.storageService != null) {
        _storageService = widget.storageService!;
      } else {
        try {
          _storageService = Provider.of<LocalStorageService>(context, listen: false);
        } catch (_) {
          _storageService = LocalStorageService();
        }
      }
      _loadPreferences();
      _loadSafetyNotes();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _recalculateClockTimers();
    }
  }

  void _loadPreferences() {
    _autoStartNextSet = _storageService.getAutoStartNextSet();
    _soundVibration = _storageService.getSoundVibration();
    _userUnit = _storageService.getUserUnit();
    _plateIncrementKg = _storageService.getPlateIncrementKg();
  }

  Future<void> _loadSafetyNotes() async {
    final programId = _currentPayload.workout?.fitnessProgramId?.toString() ?? '1';

    final notes = await _storageService.getProgramSafetyNotes(programId);
    final exId = _currentExercise?.exerciseId;
    final weId = _currentWorkoutExercise.workoutExerciseId;

    final applicable = notes.where((n) {
      final matchesEntity = (n.entityType == 'exercise' && n.entityId == exId) ||
          (n.entityType == 'workout_exercise' && n.entityId == weId);
      final validMoment = n.displayMoment == 'at exercise' || n.displayMoment == 'during set';
      final validSeverity = n.severity.toLowerCase() != 'information';
      return matchesEntity && validMoment && validSeverity;
    }).toList();

    applicable.sort((a, b) {
      final aStop = a.severity.toLowerCase().contains('stop') ? 0 : 1;
      final bStop = b.severity.toLowerCase().contains('stop') ? 0 : 1;
      return aStop.compareTo(bStop);
    });

    if (mounted) {
      setState(() {
        _safetyNotes = applicable.take(2).toList();
      });
    }
  }

  bool _isRemoteHttpUrl(String? url) =>
      url != null &&
      url.trim().isNotEmpty &&
      (url.trim().startsWith('http://') || url.trim().startsWith('https://'));

  Future<void> _initNetworkVideo(String videoUrl, int seq) async {
    final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl.trim()));
    _videoController = controller;
    try {
      await controller.initialize();
      if (!mounted || seq != _videoInitSeq) {
        controller.dispose();
        return;
      }
      await controller.setLooping(true);
      await controller.setVolume(0);
      setState(() => _isVideoInitialized = true);
      if (_stage == ActivePlayerStage.active) {
        controller.play();
      } else {
        controller.pause();
      }
    } catch (e) {
      debugPrint('Error loading network video: $e');
      if (_videoController == controller) {
        _videoController = null;
      }
      controller.dispose();
    }
  }

  Future<void> _initializeVideo() async {
    final seq = ++_videoInitSeq;
    _videoController?.dispose();
    _videoController = null;
    if (mounted) {
      setState(() => _isVideoInitialized = false);
    }

    final exercise = _currentExercise;
    if (exercise == null) return;

    final videoUrl = exercise.mediaUrl;
    final exerciseId = exercise.exerciseId.toString();
    final programId = _currentPayload.workout?.fitnessProgramId?.toString();

    final File? localVideoFile = await MediaDownloadService.resolveLocalExerciseVideo(
      exerciseId: exerciseId,
      programId: programId,
      explicitPath: videoUrl,
    );

    if (!mounted || seq != _videoInitSeq) return;

    if (localVideoFile != null && localVideoFile.existsSync()) {
      final controller = VideoPlayerController.file(localVideoFile);
      _videoController = controller;
      try {
        await controller.initialize();
        if (!mounted || seq != _videoInitSeq) {
          controller.dispose();
          return;
        }
        await controller.setLooping(true);
        await controller.setVolume(0);
        setState(() => _isVideoInitialized = true);
        if (_stage == ActivePlayerStage.active) {
          controller.play();
        } else {
          controller.pause();
        }
        return;
      } catch (e) {
        debugPrint('Error loading local video: $e');
        if (_videoController == controller) {
          _videoController = null;
        }
        controller.dispose();
      }
    }

    if (!mounted || seq != _videoInitSeq) return;
    if (_isRemoteHttpUrl(videoUrl)) {
      await _initNetworkVideo(videoUrl!, seq);
    }
  }

  // --- Clock accurate timers (T5) ---

  void _recalculateClockTimers() {
    if (!mounted) return;

    if (_stage == ActivePlayerStage.active && _isTimerRunning && !_isTimerPaused) {
      if (_targetEndTime != null) {
        final diff = _targetEndTime!.difference(DateTime.now()).inSeconds;
        setState(() {
          _remainingSeconds = diff > 0 ? diff : 0;
        });
        if (_remainingSeconds <= 0) {
          _onWorkTimerFinished();
        }
      } else if (_stopwatchStartTime != null) {
        final diff = DateTime.now().difference(_stopwatchStartTime!).inSeconds;
        setState(() {
          _elapsedStopwatchSeconds = diff;
        });
      }
    } else if (_stage == ActivePlayerStage.rest && _restTargetEndTime != null) {
      final diff = _restTargetEndTime!.difference(DateTime.now()).inSeconds;
      setState(() {
        _restRemainingSeconds = diff > 0 ? diff : 0;
      });
      if (_restRemainingSeconds <= 0) {
        _onRestFinished();
      }
    }
  }

  void _startLeadInCountdown(VoidCallback onLeadInComplete) {
    setState(() {
      _leadInCountdown = 3;
      _isTimerRunning = true;
    });

    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_leadInCountdown > 1) {
        setState(() => _leadInCountdown--);
      } else {
        timer.cancel();
        setState(() => _leadInCountdown = 0);
        onLeadInComplete();
      }
    });
  }

  void _startWorkCountdown(int durationSeconds) {
    setState(() {
      _remainingSeconds = durationSeconds;
      _targetEndTime = DateTime.now().add(Duration(seconds: durationSeconds));
      _isTimerRunning = true;
      _isTimerPaused = false;
    });

    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (timer) {
      _recalculateClockTimers();
    });
  }

  void _pauseWorkTimer() {
    _ticker?.cancel();
    _videoController?.pause();
    setState(() {
      _isTimerPaused = true;
    });
  }

  void _resumeWorkTimer() {
    setState(() {
      _targetEndTime = DateTime.now().add(Duration(seconds: _remainingSeconds));
      _isTimerPaused = false;
      _videoController?.play();
    });
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (timer) {
      _recalculateClockTimers();
    });
  }

  void _startStopwatch() {
    setState(() {
      _stopwatchStartTime = DateTime.now();
      _elapsedStopwatchSeconds = 0;
      _isTimerRunning = true;
      _isTimerPaused = false;
    });

    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _elapsedStopwatchSeconds = DateTime.now().difference(_stopwatchStartTime!).inSeconds;
      });
    });
  }

  void _onWorkTimerFinished() {
    _ticker?.cancel();
    if (_soundVibration) {
      HapticFeedback.heavyImpact();
    }

    final laterality = _currentExercise?.laterality.toLowerCase();
    if (laterality == 'unilateral' && _unilateralSide == 1) {
      setState(() {
        _isPromptingSwitchSides = true;
        _unilateralSide = 2;
        _isTimerRunning = false;
      });
      return;
    }

    _completeSet();
  }

  // --- Set Flow & Rest (T7) ---

  void _completeSet() {
    _ticker?.cancel();
    _videoController?.pause();
    _isTimerRunning = false;
    _isTimerPaused = false;
    _unilateralSide = 1;
    _isPromptingSwitchSides = false;

    final currentSet = _currentSet;
    final isLastSetOfExercise = _currentSetIndex >= _currentSets.length - 1;

    // Determine rest duration
    int restSec = currentSet?.restSeconds ?? 0;
    if (isLastSetOfExercise && _currentWorkoutExercise.restAfterExerciseSeconds != null) {
      restSec = _currentWorkoutExercise.restAfterExerciseSeconds!;
    }

    // Skip rest if 0 or empty
    if (restSec <= 0) {
      _advanceAfterRest();
      return;
    }

    // Enter Rest state
    setState(() {
      _stage = ActivePlayerStage.rest;
      _restInitialSeconds = restSec;
      _restRemainingSeconds = restSec;
      _restTargetEndTime = DateTime.now().add(Duration(seconds: restSec));
    });

    _ticker = Timer.periodic(const Duration(milliseconds: 250), (timer) {
      _recalculateClockTimers();
    });
  }

  void _add15SecondsRest() {
    setState(() {
      _restRemainingSeconds += 15;
      _restTargetEndTime = _restTargetEndTime?.add(const Duration(seconds: 15)) ??
          DateTime.now().add(Duration(seconds: _restRemainingSeconds));
    });
  }

  void _skipRest() {
    _ticker?.cancel();
    _advanceAfterRest();
  }

  void _onRestFinished() {
    _ticker?.cancel();
    if (_soundVibration) {
      HapticFeedback.mediumImpact();
    }
    if (_autoStartNextSet) {
      _advanceAfterRest();
    }
  }

  void _advanceAfterRest() {
    _ticker?.cancel();
    final isLastSetOfExercise = _currentSetIndex >= _currentSets.length - 1;

    if (!isLastSetOfExercise) {
      setState(() {
        _currentSetIndex++;
        _stage = ActivePlayerStage.active;
        _resetActiveSetState();
        _videoController?.play();
      });
    } else {
      // Last set of exercise: advance to next exercise or complete
      if (_currentExerciseIndex < _exercises.length - 1) {
        setState(() {
          _currentExerciseIndex++;
          _currentSetIndex = 0;
          _stage = ActivePlayerStage.preview;
          _stopAcknowledged = false;
          _resetActiveSetState();
        });
        _loadSafetyNotes();
        _initializeVideo();
      } else {
        setState(() {
          _stage = ActivePlayerStage.completed;
        });
      }
    }
  }

  void _resetActiveSetState() {
    _ticker?.cancel();
    _isTimerRunning = false;
    _isTimerPaused = false;
    _leadInCountdown = 0;
    _remainingSeconds = 0;
    _elapsedStopwatchSeconds = 0;
    _unilateralSide = 1;
    _isPromptingSwitchSides = false;

    final set = _currentSet;
    final mode = _resolveSetMode(set);
    if (mode == 'REPS') {
      _startStopwatch(); // Time in set stopwatch
    }
  }

  String _resolveSetMode(UserExerciseSet? set) {
    if (set == null) return 'REPS';
    if (set.setMode != null && set.setMode!.trim().isNotEmpty) {
      return set.setMode!.trim().toUpperCase();
    }
    // Fallback logic
    if (set.durationSeconds != null && set.durationSeconds! > 0) return 'TIMED';
    if (set.distanceValue != null && set.distanceValue! > 0) return 'DISTANCE';
    if (set.repsMin != null || set.repsMax != null) return 'REPS';
    return 'INVALID';
  }

  // --- Load calculation (T3, T10) ---

  String _getFormattedSetLoad(UserExerciseSet set) {
    final intensityType = set.intensityType?.toLowerCase();
    if (intensityType == 'bodyweight') {
      return FitnessContractMappers.formatLoadText(
        intensityType: 'bodyweight',
        bodyweightLabel: AppLocalizations.of(context)!.bodyweight,
      );
    }

    if (intensityType == '%1rm' || intensityType == '%tm') {
      final exId = _currentExercise?.exerciseId;
      if (exId != null) {
        final metric = intensityType == '%1rm' ? 'one_rm' : 'training_max';
        final maxRow = _storageService.getLatestExerciseMax(exId, metric);
        if (maxRow != null && maxRow['value_kg'] != null) {
          final maxKg = (maxRow['value_kg'] as num).toDouble();
          return FitnessContractMappers.computeAndFormatPercentageLoad(
            intensityValue: set.intensityValue ?? 0,
            maxKg: maxKg,
            intensityType: set.intensityType ?? '',
            plateIncrementKg: _plateIncrementKg,
            userUnit: _userUnit,
          );
        }
      }
      final typeDisplay = FitnessContractMappers.getIntensityTypeDisplay(set.intensityType);
      if (set.intensityValue != null && set.intensityValue! > 0) {
        final percentVal = set.intensityValue! % 1 == 0
            ? set.intensityValue!.toInt().toString()
            : set.intensityValue!.toStringAsFixed(1);
        return '$percentVal% $typeDisplay';
      }
      return typeDisplay;
    }

    if (set.loadValue != null && set.loadValue! > 0) {
      return FitnessContractMappers.formatLoadText(
        loadValue: set.loadValue,
        loadUnit: set.loadUnit,
        userUnit: _userUnit,
        plateIncrementKg: _plateIncrementKg,
      );
    }

    return '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (_stage == ActivePlayerStage.completed) {
      return _buildCompletedScreen(context, l10n);
    }

    if (_stage == ActivePlayerStage.rest) {
      return _buildRestScreen(context, l10n, theme);
    }

    if (_stage == ActivePlayerStage.preview) {
      return _buildPreviewScreen(context, l10n, theme);
    }

    return _buildActiveSetScreen(context, l10n, theme);
  }

  // --- Preview Screen (T4, T8) ---

  Widget _buildPreviewScreen(BuildContext context, AppLocalizations l10n, ThemeData theme) {
    final exercise = _currentExercise;
    final we = _currentWorkoutExercise;
    final hasStopNote = _safetyNotes.any((n) => n.severity.toLowerCase().contains('stop'));
    final canStart = !hasStopNote || _stopAcknowledged;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          exercise?.exerciseName ?? l10n.workoutDetails,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (we.isOptional)
            TextButton(
              onPressed: () {
                if (_currentExerciseIndex < _exercises.length - 1) {
                  setState(() {
                    _currentExerciseIndex++;
                    _currentSetIndex = 0;
                    _loadSafetyNotes();
                    _initializeVideo();
                  });
                } else {
                  Navigator.pop(context);
                }
              },
              child: Text(l10n.skipExercise),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Media (video/thumbnail) immediately below top bar
                    _buildPreviewMediaWidget(theme),
                    const SizedBox(height: 12),

                    // Exercise Title & Chips
                    Text(
                      exercise?.exerciseName ?? '',
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),

                    // Group / Optional badges
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        if (we.groupType.toLowerCase() != 'straight_set')
                          Chip(
                            label: Text(
                              '${FitnessContractMappers.getGroupTypeLabel(we.groupType)} ${we.groupLetter}'.trim(),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            backgroundColor: theme.colorScheme.secondaryContainer,
                            visualDensity: VisualDensity.compact,
                          ),
                        if (we.isOptional)
                          Chip(
                            label: Text(
                              l10n.optionalExercise,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            backgroundColor: Colors.amber.shade100,
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Choice Slots (3.6)
                    if (we.choiceOptions.isNotEmpty)
                      _buildChoiceOptionsPicker(we, l10n, theme),

                    // Muscles
                    if ((exercise?.primaryMuscles.isNotEmpty ?? false) ||
                        (exercise?.secondaryMuscles.isNotEmpty ?? false)) ...[
                      Text(
                        l10n.primaryMuscles,
                        style: theme.textTheme.labelMedium?.copyWith(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: (exercise!.primaryMuscles.isNotEmpty
                                ? exercise.primaryMuscles
                                : exercise.secondaryMuscles)
                            .map((m) => Chip(
                                  label: Text(FitnessContractMappers.cleanSlugLabel(m),
                                      style: const TextStyle(fontSize: 11)),
                                  visualDensity: VisualDensity.compact,
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // Equipment
                    if (exercise?.equipment.isNotEmpty ?? false) ...[
                      Text(
                        l10n.equipment,
                        style: theme.textTheme.labelMedium?.copyWith(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: exercise!.equipment
                            .map((e) => Chip(
                                  label: Text(FitnessContractMappers.cleanSlugLabel(e),
                                      style: const TextStyle(fontSize: 11)),
                                  visualDensity: VisualDensity.compact,
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // Setup Instructions
                    if (exercise?.setupInstructions != null &&
                        exercise!.setupInstructions!.trim().isNotEmpty) ...[
                      Text(
                        l10n.setupInstructions,
                        style: theme.textTheme.labelMedium?.copyWith(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(exercise.setupInstructions!, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                    ],

                    // Collapsible "How to" expandable
                    ExpansionTile(
                      title: Text(l10n.howToPerform, style: const TextStyle(fontWeight: FontWeight.bold)),
                      children: [
                        if (exercise?.executionSteps.isNotEmpty ?? false) ...[
                          ListTile(
                            dense: true,
                            title: Text(l10n.executionSteps,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          ...exercise!.executionSteps.asMap().entries.map(
                                (e) => Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${e.key + 1}. ',
                                          style: const TextStyle(fontWeight: FontWeight.bold)),
                                      Expanded(child: Text(e.value)),
                                    ],
                                  ),
                                ),
                              ),
                          const SizedBox(height: 8),
                        ],
                        if (exercise?.commonMistakes.isNotEmpty ?? false) ...[
                          ListTile(
                            dense: true,
                            title: Text(l10n.mistakesToAvoid,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          ...exercise!.commonMistakes.map(
                            (m) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Expanded(child: Text(m)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ],
                    ),

                    // Collapsible "Alternatives"
                    if ((exercise?.regressions.isNotEmpty ?? false) ||
                        (exercise?.progressions.isNotEmpty ?? false) ||
                        (exercise?.substitutes.isNotEmpty ?? false)) ...[
                      ExpansionTile(
                        title: Text(l10n.alternatives, style: const TextStyle(fontWeight: FontWeight.bold)),
                        children: [
                          if (exercise?.regressions.isNotEmpty ?? false)
                            ListTile(
                              dense: true,
                              title: Text(l10n.regressions, style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(exercise!.regressions.map(FitnessContractMappers.cleanSlugLabel).join(', ')),
                            ),
                          if (exercise?.progressions.isNotEmpty ?? false)
                            ListTile(
                              dense: true,
                              title: Text(l10n.progressions, style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(exercise!.progressions.map(FitnessContractMappers.cleanSlugLabel).join(', ')),
                            ),
                          if (exercise?.substitutes.isNotEmpty ?? false)
                            ListTile(
                              dense: true,
                              title: Text(l10n.substitutes, style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(exercise!.substitutes.map(FitnessContractMappers.cleanSlugLabel).join(', ')),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],

                    // Safety banners (T8) - positioned in the lower part below Alternatives
                    if (_safetyNotes.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ..._safetyNotes.map((note) => _buildSafetyBannerCard(note, l10n, theme)),
                    ],
                  ],
                ),
              ),
            ),

            // Pinned Primary Button (min height 56 dp)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                height: 56,
                width: double.infinity,
                child: FilledButton(
                  onPressed: canStart
                      ? () {
                          setState(() {
                            _stage = ActivePlayerStage.active;
                            _resetActiveSetState();
                            _videoController?.play();
                          });
                        }
                      : null,
                  child: Text(
                    l10n.startExercise,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewMediaWidget(ThemeData theme) {
    if (_isVideoInitialized && _videoController != null) {
      return AspectRatio(
        aspectRatio: _videoController!.value.aspectRatio > 0
            ? _videoController!.value.aspectRatio
            : 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: GestureDetector(
            onTap: () {
              setState(() {
                if (_videoController!.value.isPlaying) {
                  _videoController?.pause();
                } else {
                  _videoController?.play();
                }
              });
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_videoController!),
                if (!_videoController!.value.isPlaying)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(Icons.play_arrow, size: 40, color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      );
    }
    final thumbUrl = _currentExercise?.thumbnailUrl;
    if (thumbUrl != null && thumbUrl.trim().isNotEmpty) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: _buildThumbnailImage(
            thumbUrl.trim(),
            fit: BoxFit.cover,
            fallback: _buildMediaPlaceholder(theme),
          ),
        ),
      );
    }
    return _buildMediaPlaceholder(theme);
  }

  Widget _buildThumbnailImage(
    String pathOrUrl, {
    required BoxFit fit,
    required Widget fallback,
  }) {
    if (_isRemoteHttpUrl(pathOrUrl)) {
      return Image.network(
        pathOrUrl,
        fit: fit,
        errorBuilder: (_, _, _) => fallback,
      );
    }
    final localFile = File(pathOrUrl);
    if (localFile.existsSync()) {
      return Image.file(
        localFile,
        fit: fit,
        errorBuilder: (_, _, _) => fallback,
      );
    }
    return fallback;
  }

  Widget _buildMediaPlaceholder(ThemeData theme) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(Icons.fitness_center, size: 48, color: Colors.grey),
      ),
    );
  }

  Widget _buildChoiceOptionsPicker(UserWorkoutExercise we, AppLocalizations l10n, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.chooseExercise, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: we.choiceOptions.map((opt) {
              final isSelected = _currentExercise?.exerciseName.toLowerCase() == opt.toLowerCase();
              return ChoiceChip(
                label: Text(opt),
                selected: isSelected,
                onSelected: (selected) {
                  // In a choice slot, user can switch between the options
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // --- Active Set Screen (T4, T5 - must fit one screen without vertical scrolling) ---

  Widget _buildActiveSetScreen(BuildContext context, AppLocalizations l10n, ThemeData theme) {
    final exercise = _currentExercise;
    final set = _currentSet;
    final we = _currentWorkoutExercise;
    final totalSets = _currentSets.length;
    final setOrder = set != null ? set.setOrder : (_currentSetIndex + 1);
    final setMode = _resolveSetMode(set);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            _ticker?.cancel();
            Navigator.pop(context);
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              exercise?.exerciseName ?? '',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              FitnessContractMappers.formatSetOrder(setOrder, totalSets > 0 ? totalSets : 1),
              style: theme.textTheme.labelSmall?.copyWith(color: Colors.grey),
            ),
          ],
        ),
        actions: [
          if (we.groupType.toLowerCase() != 'straight_set')
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Chip(
                label: Text(
                  '${FitnessContractMappers.getGroupTypeLabel(we.groupType)} ${we.groupLetter}'.trim(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                ),
                backgroundColor: theme.colorScheme.secondaryContainer,
                visualDensity: VisualDensity.compact,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Safety banner (during set)
              if (_safetyNotes.isNotEmpty)
                ..._safetyNotes
                    .where((n) => n.displayMoment == 'during set')
                    .map((n) => _buildSafetyBannerCard(n, l10n, theme)),

              // Media: occupies the rest of the screen between top bar and hero block
              Expanded(
                child: Center(
                  child: _buildActiveMediaWidget(theme),
                ),
              ),
              const SizedBox(height: 12),

              // Hero Block (by set_mode): placed directly above the chips row ("Tempo" card)
              _buildHeroBlock(set, setMode, l10n, theme),
              const SizedBox(height: 12),

              // Chips Row (Set type, intensity, tempo)
              _buildChipsRow(set, l10n, theme),
              const SizedBox(height: 8),

              // Rotating Coaching Cue
              if (exercise?.coachingCues.isNotEmpty ?? false)
                _buildCoachingCueWidget(exercise!.coachingCues, theme),
              const SizedBox(height: 8),

              // Sets Strip (horizontal pill strip)
              if (totalSets > 1)
                _buildSetsStrip(totalSets, theme),
              const SizedBox(height: 12),

              // Collapsible "How to" Bottom Sheet trigger button
              _buildHowToBar(exercise, l10n, theme),
              const SizedBox(height: 12),

              // Primary Button (pinned at bottom, min height 56 dp)
              _buildActivePrimaryButton(setMode, l10n, theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveMediaWidget(ThemeData theme) {
    if (_isVideoInitialized && _videoController != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: _videoController!.value.aspectRatio > 0
              ? _videoController!.value.aspectRatio
              : 16 / 9,
          child: VideoPlayer(_videoController!),
        ),
      );
    }
    final thumbUrl = _currentExercise?.thumbnailUrl;
    if (thumbUrl != null && thumbUrl.trim().isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: _buildThumbnailImage(
          thumbUrl.trim(),
          fit: BoxFit.contain,
          fallback: const SizedBox.shrink(),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  // --- Hero Block per set mode (3.3, 3.4) ---

  Widget _buildHeroBlock(UserExerciseSet? set, String setMode, AppLocalizations l10n, ThemeData theme) {
    if (set == null) {
      return const SizedBox.shrink();
    }

    switch (setMode) {
      case 'TIMED':
        return _buildTimedHero(set, l10n, theme);
      case 'DISTANCE':
        return _buildDistanceHero(set, l10n, theme);
      case 'INVALID':
        return _buildInvalidHero(set, l10n, theme);
      case 'REPS':
      default:
        return _buildRepsHero(set, l10n, theme);
    }
  }

  Widget _buildRepsHero(UserExerciseSet set, AppLocalizations l10n, ThemeData theme) {
    final repsStr = FitnessContractMappers.formatRepsText(
      repsMin: set.repsMin,
      repsMax: set.repsMax,
      isAmrap: set.isAmrap,
      amrapRepCap: set.amrapRepCap,
      laterality: _currentExercise?.laterality,
      eachSideLabel: l10n.eachSide,
    );

    final loadStr = _getFormattedSetLoad(set);
    final heroTitle = loadStr.isNotEmpty ? '$loadStr x $repsStr' : '$repsStr ${l10n.reps}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            heroTitle,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        if (set.isAmrap) ...[
          const SizedBox(height: 4),
          Text(
            l10n.stopBeforeFailure,
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.amber.shade800),
          ),
        ],
        const SizedBox(height: 8),
        // Small "Time in set" stopwatch below (T5)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_outlined, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              '${l10n.timeInSet}: ${FitnessContractMappers.formatTimeText(_elapsedStopwatchSeconds)}',
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimedHero(UserExerciseSet set, AppLocalizations l10n, ThemeData theme) {
    final duration = set.durationSeconds ?? 30;
    final isUnilateral = _currentExercise?.laterality.toLowerCase() == 'unilateral';

    if (_isPromptingSwitchSides) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.swap_horiz, size: 54, color: Colors.amber),
          const SizedBox(height: 8),
          Text(
            l10n.switchSides,
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: () {
              setState(() {
                _isPromptingSwitchSides = false;
              });
              _startLeadInCountdown(() {
                _startWorkCountdown(duration);
              });
            },
            child: Text(l10n.start),
          ),
        ],
      );
    }

    if (_leadInCountdown > 0) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$_leadInCountdown',
            style: theme.textTheme.displayLarge?.copyWith(
              fontSize: 80,
              fontWeight: FontWeight.w900,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      );
    }

    final displaySeconds = _isTimerRunning ? _remainingSeconds : duration;
    final totalDuration = duration > 0 ? duration : 1;
    final progress = _isTimerRunning ? (_remainingSeconds / totalDuration).clamp(0.0, 1.0) : 1.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isUnilateral) ...[
          Chip(
            label: Text(
              _unilateralSide == 1 ? 'Side 1 (Left)' : 'Side 2 (Right)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            backgroundColor: Colors.amber.shade100,
          ),
          const SizedBox(height: 8),
        ],
        SizedBox(
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 8,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.workTimer,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: theme.colorScheme.primary,
          ),
        ),
        Text(
          FitnessContractMappers.formatTimeText(displaySeconds),
          style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  Widget _buildDistanceHero(UserExerciseSet set, AppLocalizations l10n, ThemeData theme) {
    final distStr = FitnessContractMappers.formatDistanceText(set.distanceValue, set.distanceUnit);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          distStr,
          style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_outlined, size: 18, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              FitnessContractMappers.formatTimeText(_elapsedStopwatchSeconds),
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInvalidHero(UserExerciseSet set, AppLocalizations l10n, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.doAsPrescribed,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          _currentWorkoutExercise.sourceNotation,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // --- Chips Row (Set type, intensity, tempo) ---

  Widget _buildChipsRow(UserExerciseSet? set, AppLocalizations l10n, ThemeData theme) {
    if (set == null) return const SizedBox.shrink();

    final badgeLabel = FitnessContractMappers.getSetTypeBadgeLabel(set.setType);
    final isWarmup = set.setType.toLowerCase().contains('warm');
    final intensityStr = FitnessContractMappers.formatRpeRirText(set.intensityType, set.intensityValue);
    final tempoStr = FitnessContractMappers.formatTempoText(set.cadence);

    return Center(
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        alignment: WrapAlignment.center,
        children: [
          Chip(
            label: Text(badgeLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
            backgroundColor: isWarmup ? Colors.orange.shade100 : theme.colorScheme.primaryContainer,
            visualDensity: VisualDensity.compact,
          ),
          if (intensityStr.isNotEmpty)
            Chip(
              label: Text(intensityStr, style: const TextStyle(fontSize: 11)),
              visualDensity: VisualDensity.compact,
            ),
          if (tempoStr.isNotEmpty)
            Chip(
              label: Text(tempoStr, style: const TextStyle(fontSize: 11)),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }

  Widget _buildCoachingCueWidget(List<String> cues, ThemeData theme) {
    final cue = cues[_currentSetIndex % cues.length];
    if (cue.trim().isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lightbulb_outline, size: 16, color: Colors.amber),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              cue,
              style: theme.textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSetsStrip(int totalSets, ThemeData theme) {
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: totalSets,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final isCurrent = index == _currentSetIndex;
          final isPassed = index < _currentSetIndex;
          final setItem = index < _currentSets.length ? _currentSets[index] : null;

          final label = setItem != null
              ? FitnessContractMappers.formatRepsOrAmrap(
                  repsMin: setItem.repsMin,
                  repsMax: setItem.repsMax,
                  isAmrap: setItem.isAmrap,
                  amrapRepCap: setItem.amrapRepCap,
                )
              : '${index + 1}';

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isCurrent
                  ? theme.colorScheme.primary
                  : (isPassed
                      ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4)
                      : theme.colorScheme.surfaceContainerHighest),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              label.isNotEmpty ? label : '${index + 1}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                color: isCurrent
                    ? theme.colorScheme.onPrimary
                    : (isPassed ? Colors.grey : theme.colorScheme.onSurface),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHowToBar(UserExercise? exercise, AppLocalizations l10n, ThemeData theme) {
    return InkWell(
      onTap: () => _openHowToBottomSheet(exercise, l10n, theme),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline, size: 16),
            const SizedBox(width: 8),
            Text(l10n.howToPerform, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const Spacer(),
            const Icon(Icons.keyboard_arrow_up, size: 18),
          ],
        ),
      ),
    );
  }

  void _openHowToBottomSheet(UserExercise? exercise, AppLocalizations l10n, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    exercise?.exerciseName ?? '',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (exercise?.setupInstructions != null &&
                      exercise!.setupInstructions!.trim().isNotEmpty) ...[
                    Text(l10n.setupInstructions,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(exercise.setupInstructions!),
                    const SizedBox(height: 16),
                  ],
                  if (exercise?.executionSteps.isNotEmpty ?? false) ...[
                    Text(l10n.executionSteps,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    ...exercise!.executionSteps.asMap().entries.map(
                          (e) => Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${e.key + 1}. ',
                                    style: const TextStyle(fontWeight: FontWeight.bold)),
                                Expanded(child: Text(e.value)),
                              ],
                            ),
                          ),
                        ),
                    const SizedBox(height: 16),
                  ],
                  if (exercise?.commonMistakes.isNotEmpty ?? false) ...[
                    Text(l10n.mistakesToAvoid,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    ...exercise!.commonMistakes.map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(bottom: 6.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                            Expanded(child: Text(m)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- Primary Button by mode (3.3) ---

  Widget _buildActivePrimaryButton(String setMode, AppLocalizations l10n, ThemeData theme) {
    final set = _currentSet;

    if (setMode == 'TIMED') {
      final duration = set?.durationSeconds ?? 30;
      if (!_isTimerRunning) {
        return SizedBox(
          height: 56,
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              _startLeadInCountdown(() {
                _startWorkCountdown(duration);
              });
            },
            child: Text(l10n.start, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        );
      }

      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 56,
              child: OutlinedButton(
                onPressed: _completeSet,
                child: Text(l10n.doneEarly),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: _isTimerPaused ? _resumeWorkTimer : _pauseWorkTimer,
                child: Text(_isTimerPaused ? l10n.resume : l10n.pause),
              ),
            ),
          ),
        ],
      );
    }

    if (setMode == 'DISTANCE') {
      return SizedBox(
        height: 56,
        width: double.infinity,
        child: FilledButton(
          onPressed: () {
            if (!_isTimerRunning) {
              _startStopwatch();
            } else {
              _completeSet();
            }
          },
          child: Text(
            !_isTimerRunning ? l10n.start : l10n.done,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    // Default REPS or INVALID
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: FilledButton(
        onPressed: _completeSet,
        child: Text(
          l10n.done,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // --- Rest Screen (T7) ---

  Widget _buildRestScreen(BuildContext context, AppLocalizations l10n, ThemeData theme) {
    final totalRest = _restInitialSeconds > 0 ? _restInitialSeconds : 1;
    final progress = (_restRemainingSeconds / totalRest).clamp(0.0, 1.0);

    final isLastSetOfExercise = _currentSetIndex >= _currentSets.length - 1;
    final hasNextExercise = _currentExerciseIndex < _exercises.length - 1;

    String nextPreviewTitle = '';
    String nextPreviewSubtitle = '';

    if (!isLastSetOfExercise && _currentSetIndex + 1 < _currentSets.length) {
      final nextSet = _currentSets[_currentSetIndex + 1];
      nextPreviewTitle = '${l10n.nextSetTarget}: Set ${nextSet.setOrder} of ${_currentSets.length}';
      final reps = FitnessContractMappers.formatRepsText(
        repsMin: nextSet.repsMin,
        repsMax: nextSet.repsMax,
        isAmrap: nextSet.isAmrap,
        amrapRepCap: nextSet.amrapRepCap,
      );
      final load = _getFormattedSetLoad(nextSet);
      nextPreviewSubtitle = load.isNotEmpty ? '$load x $reps' : '$reps ${l10n.reps}';
    } else if (hasNextExercise) {
      final nextExPayload = _exercises[_currentExerciseIndex + 1];
      nextPreviewTitle = 'Next: ${nextExPayload.exercise?.exerciseName ?? ""}';
      nextPreviewSubtitle = '${nextExPayload.sets.length} ${l10n.sets}';
    } else {
      nextPreviewTitle = l10n.lastSetCompleted;
      nextPreviewSubtitle = l10n.workoutCompleted;
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.restTimer, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              // Circular progress ring placed above the numbers
              SizedBox(
                width: 88,
                height: 88,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              // Countdown timer numbers below the ring
              Text(
                FitnessContractMappers.formatTimeText(_restRemainingSeconds),
                style: theme.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 32),

              // Next target preview card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nextPreviewTitle,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      nextPreviewSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons: +15 s and Skip
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: OutlinedButton(
                        onPressed: _add15SecondsRest,
                        child: Text(l10n.plus15s, style: const TextStyle(fontSize: 16)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: FilledButton(
                        onPressed: _skipRest,
                        child: Text(l10n.skip, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Completed Screen ---

  Widget _buildCompletedScreen(BuildContext context, AppLocalizations l10n) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
                const SizedBox(height: 16),
                Text(
                  l10n.workoutCompleted,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.finishWorkout, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Safety Banner Card (T8) ---

  Widget _buildSafetyBannerCard(UserSafetyNote note, AppLocalizations l10n, ThemeData theme) {
    final isStop = note.severity.toLowerCase().contains('stop');
    final bgColor = isStop ? Colors.red.shade50 : Colors.amber.shade50;
    final borderColor = isStop ? Colors.red.shade300 : Colors.amber.shade300;
    final iconColor = isStop ? Colors.red.shade800 : Colors.amber.shade800;
    final icon = isStop ? Icons.block : Icons.warning_amber_rounded;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  note.statementSummary,
                  style: TextStyle(
                    color: iconColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          if (note.statementText.isNotEmpty && note.statementText != note.statementSummary) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 32.0),
              child: Text(
                note.statementText,
                style: TextStyle(color: iconColor.withValues(alpha: 0.9), fontSize: 13),
              ),
            ),
          ],
          if (isStop && !_stopAcknowledged && _stage == ActivePlayerStage.preview) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade900,
                  side: BorderSide(color: Colors.red.shade700),
                ),
                onPressed: () {
                  setState(() => _stopAcknowledged = true);
                },
                child: Text(l10n.iUnderstand),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
