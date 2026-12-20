import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:life_system/data/services/media_download_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/l10n/app_localizations.dart';

/// Single Exercise Execution Screen conforming to NSCA-CSCS (acute loading,
/// periodization, bioenergetic rest ratios), ACSM (energy expenditure via MET formula),
/// and NASM (movement pattern, kinetic chain, cadence/tempo).
class SingleExerciseExecutionScreen extends StatefulWidget {
  final ExerciseExecutionPayload? payload;
  final List<ExerciseExecutionPayload> exercises;
  final int initialIndex;

  const SingleExerciseExecutionScreen({
    super.key,
    this.payload,
    this.exercises = const [],
    this.initialIndex = 0,
  });

  @override
  State<SingleExerciseExecutionScreen> createState() => _SingleExerciseExecutionScreenState();
}

class _SingleExerciseExecutionScreenState extends State<SingleExerciseExecutionScreen> {
  Timer? _timer;
  bool _isPlaying = false;
  
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  late int _currentDuration;
  late int _currentSeries;
  late int _currentReps;
  late int _currentRest;
  
  late int _initialDuration;
  late int _initialSeries;
  late int _initialReps;
  late int _initialRest;

  int _currentSetIndex = 0;
  bool _isResting = false;

  late List<ExerciseExecutionPayload> _exercises;
  late int _currentExerciseIndex;

  ExerciseExecutionPayload get _currentPayload =>
      _exercises.isNotEmpty ? _exercises[_currentExerciseIndex] : widget.payload!;

  UserExerciseSet? get _currentSet {
    final sets = _currentPayload.sets;
    if (sets.isNotEmpty && _currentSetIndex < sets.length) {
      return sets[_currentSetIndex];
    }
    return null;
  }

  /// Parses NSCA/NASM cadence (tempo notation e.g., '2-0-1-0' or '3-1-1-0')
  /// Returns total seconds per repetition (eccentric + isometric + concentric + pause).
  int _parseCadenceSeconds(String? cadence) {
    if (cadence == null || cadence.isEmpty) return 3; // Standard 3s per repetition
    final parts = cadence.split(RegExp(r'[-/:]'));
    int total = 0;
    for (final part in parts) {
      final val = int.tryParse(part.trim());
      if (val != null) {
        total += val;
      }
    }
    return total > 0 ? total : 3;
  }

  /// Calculates the work interval duration in seconds.
  /// If [durationSeconds] is explicitly specified (e.g. isometric hold, plank, cardio interval), uses it.
  /// Otherwise, computes Time Under Tension (TUT) from reps * cadence tempo.
  int _calculateWorkDuration({
    int? durationSeconds,
    required int reps,
    String? cadence,
  }) {
    if (durationSeconds != null && durationSeconds > 0) {
      return durationSeconds;
    }
    final secPerRep = _parseCadenceSeconds(cadence);
    return reps * secPerRep;
  }

  void _setupSet(UserExerciseSet? set) {
    final reps = set?.repsMax ?? set?.repsMin ?? 10;
    final cadence = set?.cadence;
    final rest = set?.restSeconds ?? _currentPayload.workoutExercise.restAfterExerciseSeconds ?? 60;
    
    _initialReps = reps;
    _initialRest = rest;
    _initialDuration = _calculateWorkDuration(
      durationSeconds: set?.durationSeconds,
      reps: reps,
      cadence: cadence,
    );

    _currentReps = _initialReps;
    _currentRest = _initialRest;
    _currentDuration = _initialDuration;
  }

  void _setupCurrentExerciseState() {
    final sets = _currentPayload.sets;
    _initialSeries = sets.isNotEmpty ? sets.length : 1;
    _currentSeries = _initialSeries;
    _setupSet(sets.isNotEmpty ? sets.first : null);
  }

  @override
  void initState() {
    super.initState();
    if (widget.exercises.isNotEmpty) {
      _exercises = widget.exercises;
      _currentExerciseIndex = widget.initialIndex.clamp(0, _exercises.length - 1);
    } else if (widget.payload != null) {
      _exercises = [widget.payload!];
      _currentExerciseIndex = 0;
    } else {
      _exercises = [];
      _currentExerciseIndex = 0;
    }
    _setupCurrentExerciseState();
  }

  Future<void> _initializeVideo() async {
    _videoController?.dispose();
    _videoController = null;
    if (mounted) {
      setState(() => _isVideoInitialized = false);
    }

    if (_exercises.isEmpty) return;
    final currentPayload = _currentPayload;
    final exercise = currentPayload.exercise;
    if (exercise == null) return;

    final videoUrl = exercise.mediaUrl;
    final exerciseId = exercise.exerciseId.toString();
    final programId = currentPayload.workout?.fitnessProgramId?.toString();

    // 1. Resolve local file (Offline-First)
    File? localVideoFile = await MediaDownloadService.resolveLocalExerciseVideo(
      exerciseId: exerciseId,
      programId: programId,
      explicitPath: videoUrl,
    );

    if (!mounted) return;

    if (localVideoFile != null && localVideoFile.existsSync()) {
      final controller = VideoPlayerController.file(localVideoFile);
      _videoController = controller;
      try {
        await controller.initialize();
        if (!mounted) {
          controller.dispose();
          return;
        }
        await controller.setLooping(true);
        setState(() => _isVideoInitialized = true);
        return;
      } catch (e) {
        debugPrint('Error initializing local video: $e');
        if (_videoController == controller) {
          _videoController = null;
        }
        controller.dispose();
      }
    }

    if (!mounted) return;
    if (videoUrl != null &&
        videoUrl.isNotEmpty &&
        (videoUrl.startsWith('http://') || videoUrl.startsWith('https://'))) {
      // 2. Fallback to network only if local file is absent or unreadable and URL is remote
      final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      _videoController = controller;
      try {
        await controller.initialize();
        if (!mounted) {
          controller.dispose();
          return;
        }
        await controller.setLooping(true);
        setState(() => _isVideoInitialized = true);
      } catch (e) {
        debugPrint('Error initializing network video: $e');
        if (_videoController == controller) {
          _videoController = null;
        }
        controller.dispose();
        if (mounted) {
          setState(() => _isVideoInitialized = false);
        }
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_videoController == null) {
      _initializeVideo();
    }
  }

  void _loadNextExercise() {
    _timer?.cancel();
    _isPlaying = false;
    _isResting = false;
    _currentExerciseIndex++;
    _currentSetIndex = 0;
    _setupCurrentExerciseState();
    _initializeVideo();
  }

  void _skipRest() {
    if (!_isResting) return;
    setState(() {
      _isResting = false;
      _currentSeries--;
      _currentSetIndex++;
      if (_currentSeries > 0) {
        _setupSet(_currentSet);
        _videoController?.seekTo(Duration.zero);
        if (_isPlaying) {
          _videoController?.play();
        }
      } else {
        _currentSeries = 0;
        _currentReps = 0;
        _currentDuration = 0;
        _currentRest = 0;
        _timer?.cancel();
        _isPlaying = false;
        _videoController?.pause();
      }
    });
  }

  void _onActionButtonPressed() {
    if (_currentExerciseIndex < _exercises.length - 1) {
      setState(() {
        _loadNextExercise();
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _videoController?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _videoController?.play();
        _startTimer();
      } else {
        _videoController?.pause();
        _timer?.cancel();
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_isResting) {
          if (_currentRest > 0) {
            _currentRest--;
          } else {
            // Rest interval finished -> advance to next set
            _isResting = false;
            _currentSeries--;
            _currentSetIndex++;
            
            if (_currentSeries > 0) {
              _setupSet(_currentSet);
              _videoController?.seekTo(Duration.zero);
              _videoController?.play();
            } else {
              _currentSeries = 0;
              _currentReps = 0;
              _currentDuration = 0;
              _currentRest = 0;
              _timer?.cancel();
              _isPlaying = false;
              _videoController?.pause();
            }
          }
        } else {
          // Exercising (Work interval)
          if (_currentDuration > 0) {
            _currentDuration--;
            final cadence = _currentSet?.cadence;
            final secPerRep = _parseCadenceSeconds(cadence);
            if (secPerRep > 0) {
              final repsLeft = (_currentDuration / secPerRep).ceil();
              _currentReps = repsLeft.clamp(0, _initialReps);
            }
          } else {
            _currentReps = 0;
            // Set finished -> trigger bioenergetic rest
            if (_currentRest > 0) {
              _isResting = true;
              _videoController?.pause();
            } else {
              _currentSeries--;
              _currentSetIndex++;
              if (_currentSeries > 0) {
                _setupSet(_currentSet);
              } else {
                _currentSeries = 0;
                _currentReps = 0;
                _currentDuration = 0;
                _timer?.cancel();
                _isPlaying = false;
                _videoController?.pause();
              }
            }
          }
        }
      });
    });
  }
  
  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    final exerciseName = _currentPayload.exercise?.exerciseName ?? l10n.exerciseExecution;
    // final movementPattern = widget.payload.exercise?.movementPattern;
    // final primaryMuscles = widget.payload.exercise?.primaryMuscles ?? [];
    final currentSet = _currentSet;
    final cadence = currentSet?.cadence;
    final loadValue = currentSet?.loadValue;
    final loadUnit = currentSet?.loadUnit ?? 'kg';
    final intensityType = currentSet?.intensityType?.trim();
    final intensityVal = currentSet?.intensityValue;
    final durationSeconds = currentSet?.durationSeconds;
    final distanceValue = currentSet?.distanceValue;
    final distanceUnit = currentSet?.distanceUnit?.trim().isNotEmpty == true ? currentSet!.distanceUnit!.trim() : 'm';
    final videoHeight = (MediaQuery.sizeOf(context).height * 0.55).clamp(320.0, 560.0);

    // Point 5: Set Metrics Card lines
    final setMetricsLines = <String>[];
    if (intensityVal != null) {
      if (intensityType != null && intensityType.isNotEmpty) {
        setMetricsLines.add('$intensityType: $intensityVal');
      } else {
        setMetricsLines.add('${l10n.intensity}: $intensityVal');
      }
    }
    if (loadValue != null && loadValue > 0) {
      setMetricsLines.add('$loadValue $loadUnit');
    }
    if (durationSeconds != null && durationSeconds > 0) {
      setMetricsLines.add('${l10n.duration}: ${durationSeconds}s');
    }
    if (distanceValue != null && distanceValue > 0) {
      setMetricsLines.add('$distanceValue $distanceUnit');
    }

    // Point 3 & 4: Muscles and Intensity Type texts
    final primaryMuscles = _currentPayload.exercise?.primaryMuscles ?? [];
    final secondaryMuscles = _currentPayload.exercise?.secondaryMuscles ?? [];
    final allMuscles = primaryMuscles.isNotEmpty ? primaryMuscles : secondaryMuscles;
    final musclesText = allMuscles.isNotEmpty ? allMuscles.join(', ') : null;
    final hasIntensityType = intensityType != null && intensityType.isNotEmpty;

    // Point 6: Execution steps
    final executionSteps = _extractExecutionSteps(_currentPayload.exercise?.executionSteps);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$exerciseName ${l10n.execution}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Point 2: Segmented progress bar below the Top bar
          if (_exercises.length > 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: List.generate(_exercises.length, (index) {
                  final isCompletedOrCurrent = index <= _currentExerciseIndex;
                  return Expanded(
                    child: Container(
                      height: 4.0,
                      margin: EdgeInsets.only(right: index < _exercises.length - 1 ? 4.0 : 0),
                      decoration: BoxDecoration(
                        color: isCompletedOrCurrent ? Colors.green : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2.0),
                      ),
                    ),
                  );
                }),
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
            // Exercise name removed below the upper bar per user request (kept in comment per Rule 16):
            // Text(
            //   exerciseName,
            //   style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            //   textAlign: TextAlign.center,
            // ),
            // const SizedBox(height: 8),

            // NASM & Biomechanics Chips: movement_pattern & primary_muscles removed per user request (kept in comment per Rule 16)
            /*
            if (movementPattern != null || primaryMuscles.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 4,
                alignment: WrapAlignment.center,
                children: [
                  if (movementPattern != null)
                    Chip(
                      avatar: const Icon(Icons.accessibility_new, size: 16),
                      label: Text('${l10n.movementPattern}: $movementPattern'),
                    ),
                  if (primaryMuscles.isNotEmpty)
                    Chip(
                      avatar: const Icon(Icons.fitness_center, size: 16),
                      label: Text('${l10n.primaryMuscles}: ${primaryMuscles.join(', ')}'),
                    ),
                ],
              ),
            */

            // Video Player (enlarged to occupy most of the screen vertically)
            if (_videoController != null && _isVideoInitialized)
              Container(
                height: videoHeight,
                width: double.infinity,
                color: Colors.black,
                child: Center(
                  child: AspectRatio(
                    aspectRatio: _videoController!.value.aspectRatio,
                    child: VideoPlayer(_videoController!),
                  ),
                ),
              )
            else if (_videoController != null && !_isVideoInitialized)
              SizedBox(
                height: videoHeight,
                width: double.infinity,
                child: const Center(child: CircularProgressIndicator()),
              )
            else
              Container(
                height: videoHeight,
                width: double.infinity,
                color: Colors.black87,
                child: const Center(
                  child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
                ),
              ),
            const SizedBox(height: 16),
            
            // Main Countdown Timer in the same row (Wrap ensures responsiveness on small viewports)
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  _isResting ? '${l10n.restingTime}: ' : '${l10n.countdownTimer}: ',
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                    color: _isResting ? Colors.green.shade700 : Colors.black87,
                  ),
                ),
                Text(
                  _formatTime(_isResting ? _currentRest : _currentDuration), 
                  style: TextStyle(
                    fontSize: 32, 
                    fontWeight: FontWeight.bold, 
                    color: _isResting ? Colors.green : Colors.deepPurple,
                  ),
                ),
                if (_isResting) ...[
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: const Size(0, 32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _skipRest,
                    icon: const Icon(Icons.skip_next, size: 16),
                    label: Text(
                      l10n.skip,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            
            // Counter Cards & Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCounterCard(l10n.reps, '$_currentReps/$_initialReps'),
                _buildCounterCard(l10n.sets, '$_currentSeries/$_initialSeries'),
                FloatingActionButton(
                  onPressed: () {
                     if (_currentReps == 0 && _currentSeries == 0 && _currentDuration == 0 && _currentRest == 0) {
                       setState(() {
                         _currentSetIndex = 0;
                         _currentSeries = _initialSeries;
                         final sets = _currentPayload.sets;
                         _setupSet(sets.isNotEmpty ? sets.first : null);
                         _isResting = false;
                         _isPlaying = true;
                         _videoController?.seekTo(Duration.zero);
                         _videoController?.play();
                         _startTimer();
                       });
                     } else {
                       _togglePlayPause();
                     }
                  },
                  backgroundColor: _isResting ? Colors.green : Colors.deepPurple,
                  child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
                ),
              ],
            ),
            // Points 3, 4, 5: Set Metrics Card, Cadence Card, Intensity Type, and Muscles Text
            Builder(
              builder: (context) {
                final hasMetricsCard = setMetricsLines.isNotEmpty;
                final hasCadenceCard = cadence != null && cadence.trim().isNotEmpty;
                final hasMuscles = musclesText != null && musclesText.isNotEmpty;
                final hasIntensity = hasIntensityType;

                if (!hasMetricsCard && !hasCadenceCard && !hasMuscles && !hasIntensity) {
                  return const SizedBox.shrink();
                }

                final hasRow1 = hasMetricsCard || hasCadenceCard || hasIntensity;

                return Column(
                  children: [
                    if (hasRow1) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          // Point 5: Card before Cadence displaying set metrics
                          if (hasMetricsCard)
                            _buildSetMetricsCard(setMetricsLines),
                          // Cadence / Tempo Card at the left side
                          if (hasCadenceCard)
                            _buildSmallCard(l10n.tempoCadence, cadence.trim()),
                          // Beside Cadence: text with the value of ExercisesSet.intensity_type
                          if (hasIntensity)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.deepPurple.shade200),
                              ),
                              child: Text(
                                intensityType,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                    // Primary Muscles text alone in the next row (above the Execution Steps card)
                    if (hasMuscles) ...[
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          '${l10n.primaryMuscles}: $musclesText',
                          textAlign: TextAlign.center,
                          softWrap: true,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                  ],
                );
              },
            ),

            // Point 6: Execution Steps Card (before Coaching Cues)
            if (executionSteps.isNotEmpty) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.format_list_numbered, color: Colors.deepPurple, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            l10n.executionSteps,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...executionSteps.asMap().entries.map((entry) {
                        final stepNumber = entry.key + 1;
                        final stepText = entry.value;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$stepNumber. ',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.deepPurple),
                              ),
                              Expanded(
                                child: Text(
                                  stepText,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Coaching Cues / Setup Instructions (NASM kinetic chain cues)
            if (_currentPayload.exercise?.coachingCues.isNotEmpty == true) ...[
              Card(
                color: Colors.deepPurple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.lightbulb_outline, color: Colors.deepPurple, size: 20),
                          const SizedBox(width: 8),
                          Text(l10n.coachingCues, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ..._currentPayload.exercise!.coachingCues.map((cue) => Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text('• $cue', style: const TextStyle(fontSize: 14)),
                      )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onActionButtonPressed,
                child: Text(
                  _currentExerciseIndex < _exercises.length - 1
                      ? l10n.nextExercise
                      : l10n.endWorkout,
                ),
              ),
            ),
            const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _extractExecutionSteps(List<dynamic>? rawSteps) {
    if (rawSteps == null || rawSteps.isEmpty) return const [];
    final steps = <String>[];
    for (final item in rawSteps) {
      String stepText = '';
      if (item is String) {
        stepText = item.trim();
      } else if (item is Map) {
        stepText = (item['instruction'] ??
                item['text'] ??
                item['step'] ??
                item['description'] ??
                item.values.firstOrNull ??
                '')
            .toString()
            .trim();
      } else if (item != null) {
        stepText = item.toString().trim();
      }
      if (stepText.isEmpty) continue;
      final stripped = stepText.replaceFirst(RegExp(r'^(step\s*)?\d+[\.\)\-:]\s*', caseSensitive: false), '').trim();
      steps.add(stripped.isNotEmpty ? stripped : stepText);
    }
    return steps;
  }

  Widget _buildSetMetricsCard(List<String> metricsLines) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: metricsLines.map((line) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 1.0),
            child: Text(
              line,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildCounterCard(String title, String value) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallCard(String title, String value) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
