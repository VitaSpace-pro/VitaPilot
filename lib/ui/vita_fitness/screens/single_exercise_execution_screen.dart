import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:vita_pilot/domain/models/exercise_prescription.dart';
import 'package:vita_pilot/domain/models/media_attachment.dart';

class SingleExerciseExecutionScreen extends StatefulWidget {
  final ExercisePrescription exercise;

  const SingleExerciseExecutionScreen({super.key, required this.exercise});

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
  
  late final int _initialDuration;
  late final int _initialSeries;
  late final int _initialReps;
  late final int _initialRest;

  bool _isResting = false;

  @override
  void initState() {
    super.initState();
    _initialDuration = widget.exercise.durationSeconds ?? 0;
    _initialSeries = widget.exercise.sets ?? 0;
    _initialReps = widget.exercise.repetitions ?? 0;
    _initialRest = widget.exercise.restSeconds ?? 0;
    
    _currentDuration = _initialDuration;
    _currentSeries = _initialSeries;
    _currentReps = _initialReps;
    _currentRest = _initialRest;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_videoController == null) {
      final localeName = Localizations.localeOf(context).languageCode;
      final media = widget.exercise.definition?.media;
      if (media != null && media.type == MediaType.video) {
        final videoUrl = media.getUrlFor(localeName);
        if (videoUrl.isNotEmpty) {
          _videoController = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
            ..initialize().then((_) {
              if (mounted) {
                setState(() {
                  _isVideoInitialized = true;
                });
              }
            });
        }
      }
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
            // Rest finished
            _isResting = false;
            _currentSeries--;
            
            if (_currentSeries > 0) {
              _currentReps = _initialReps;
              _currentDuration = _initialDuration;
            } else {
              _currentSeries = 0;
              _currentReps = 0;
              _timer?.cancel();
              _isPlaying = false;
            }
          }
        } else {
          // Exercising
          if (_currentDuration > 0) {
            _currentDuration--;
          } else {
            // Duration is 0. Decrement reps.
            _currentReps--;
            
            if (_currentReps > 0) {
              _currentDuration = _initialDuration;
            } else {
              // Reps finished. Rest before decrementing series.
              if (_initialRest > 0) {
                _isResting = true;
                _currentRest = _initialRest;
              } else {
                _currentSeries--;
                if (_currentSeries > 0) {
                  _currentReps = _initialReps;
                  _currentDuration = _initialDuration;
                } else {
                  _currentSeries = 0;
                  _currentReps = 0;
                  _timer?.cancel();
                  _isPlaying = false;
                }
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
    // using placeholder localization if needed
    final exerciseName = widget.exercise.definition?.name ?? 'Exercise';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise Execution'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(exerciseName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            
            // Video Player
            if (_videoController != null && _isVideoInitialized)
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.black,
                child: AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: VideoPlayer(_videoController!),
                ),
              )
            else if (_videoController != null && !_isVideoInitialized)
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.black87,
                child: const Center(child: CircularProgressIndicator()),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.black87,
                child: const Center(
                  child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
                ),
              ),
            const SizedBox(height: 32),
            
            // Main Countdown Timer
            const Text('Countdown Timer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              _formatTime(_currentDuration), 
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.deepPurple)
            ),
            
            const Spacer(),
            
            // Bottom Row (Reps, Series, Play/Pause)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCounterCard('Reps', '$_currentReps/$_initialReps'),
                _buildCounterCard('Series', '$_currentSeries/$_initialSeries'),
                FloatingActionButton(
                  onPressed: () {
                     if (_currentReps == 0 && _currentSeries == 0 && _currentDuration == 0) {
                       // if finished, maybe reset?
                       setState(() {
                         _currentDuration = _initialDuration;
                         _currentSeries = _initialSeries;
                         _currentReps = _initialReps;
                         _currentRest = _initialRest;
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
                  backgroundColor: Colors.deepPurple,
                  child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Rest Timer
            const Text('Resting Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              _formatTime(_currentRest), 
              style: TextStyle(
                fontSize: 48, 
                fontWeight: FontWeight.bold, 
                color: _isResting ? Colors.green : Colors.grey
              )
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterCard(String title, String value) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
