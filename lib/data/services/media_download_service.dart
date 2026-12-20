import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

typedef MediaProgressCallback = void Function(
  int completed,
  int total,
  double progress,
  String currentItem,
);

class MediaDownloadResult {
  final Map<String, dynamic> updatedProgramData;
  final Map<String, dynamic> updatedRelatedTables;
  final int totalCount;
  final int successCount;
  final int failureCount;

  const MediaDownloadResult({
    required this.updatedProgramData,
    required this.updatedRelatedTables,
    required this.totalCount,
    required this.successCount,
    required this.failureCount,
  });
}

class MediaDownloadService {
  final http.Client _client;
  final String? baseDirOverride;

  MediaDownloadService({
    http.Client? client,
    this.baseDirOverride,
  }) : _client = client ?? http.Client();

  Future<String> _getMediaDirectory(String programId) async {
    final root = baseDirOverride ?? (await getApplicationDocumentsDirectory()).path;
    final mediaDir = Directory(p.join(root, 'media', 'programs', programId));
    if (!await mediaDir.exists()) {
      await mediaDir.create(recursive: true);
    }
    return mediaDir.path;
  }

  void _addMediaAndThumbTasks(
    List<_MediaTask> tasks,
    Map<String, dynamic> item, {
    required String mediaCategory,
    required String thumbCategory,
    required String id,
  }) {
    final mediaUrl = item['media_url'];
    if (mediaUrl is String && mediaUrl.trim().isNotEmpty && _isRemoteUrl(mediaUrl.trim())) {
      tasks.add(_MediaTask(
        url: mediaUrl.trim(),
        category: mediaCategory,
        id: id,
        applyLocalPath: (path) => item['media_url'] = path,
      ));
    }
    final thumbUrl = item['thumbnail_url'];
    if (thumbUrl is String && thumbUrl.trim().isNotEmpty && _isRemoteUrl(thumbUrl.trim())) {
      tasks.add(_MediaTask(
        url: thumbUrl.trim(),
        category: thumbCategory,
        id: id,
        applyLocalPath: (path) => item['thumbnail_url'] = path,
      ));
    }
  }

  /// Extracts all download tasks (url, updateCallback) from the program/plan/workout and related tables.
  List<_MediaTask> _collectMediaTasks({
    required Map<String, dynamic> programData,
    required Map<String, dynamic> relatedTables,
  }) {
    final tasks = <_MediaTask>[];

    // 1. Program-level media
    _addMediaAndThumbTasks(
      tasks,
      programData,
      mediaCategory: 'program_media',
      thumbCategory: 'program_thumbnail',
      id: programData['id']?.toString() ?? programData['fitness_program_id']?.toString() ?? 'program',
    );

    // 2. Training plan media (single standalone plan or list of program plans)
    final singlePlan = relatedTables['training_plan'];
    if (singlePlan is Map<String, dynamic>) {
      _addMediaAndThumbTasks(
        tasks,
        singlePlan,
        mediaCategory: 'training_plan_media',
        thumbCategory: 'training_plan_thumb',
        id: singlePlan['training_plan_id']?.toString() ?? singlePlan['id']?.toString() ?? 'plan',
      );
    }
    final trainingPlans = relatedTables['training_plans'];
    if (trainingPlans is List) {
      for (final item in trainingPlans) {
        if (item is Map<String, dynamic>) {
          _addMediaAndThumbTasks(
            tasks,
            item,
            mediaCategory: 'training_plan_media',
            thumbCategory: 'training_plan_thumb',
            id: item['training_plan_id']?.toString() ?? item['id']?.toString() ?? 'plan',
          );
        }
      }
    }

    // 3. Workout media (single standalone/sample workout or list of workouts)
    final singleWorkout = relatedTables['workout'];
    if (singleWorkout is Map<String, dynamic>) {
      _addMediaAndThumbTasks(
        tasks,
        singleWorkout,
        mediaCategory: 'workout_media',
        thumbCategory: 'workout_thumb',
        id: singleWorkout['workout_id']?.toString() ?? singleWorkout['id']?.toString() ?? 'workout',
      );
    }
    final workouts = relatedTables['workouts'];
    if (workouts is List) {
      for (final item in workouts) {
        if (item is Map<String, dynamic>) {
          _addMediaAndThumbTasks(
            tasks,
            item,
            mediaCategory: 'workout_media',
            thumbCategory: 'workout_thumb',
            id: item['workout_id']?.toString() ?? item['id']?.toString() ?? 'workout',
          );
        }
      }
    }

    // 4. Exercises media (videos and thumbnails for all downloaded exercises)
    final exercises = relatedTables['exercises'];
    if (exercises is List) {
      for (var item in exercises) {
        if (item is Map<String, dynamic>) {
          final exerciseId = item['exercise_id']?.toString() ?? item['id']?.toString() ?? 'unknown';
          _addMediaAndThumbTasks(
            tasks,
            item,
            mediaCategory: 'exercise_video',
            thumbCategory: 'exercise_thumb',
            id: exerciseId,
          );
        }
      }
    }

    // 5. Tracking modules media (if present)
    for (final tableKey in ['catalog_tracking_modules', 'user_tracking_modules', 'tracking_modules']) {
      final modules = relatedTables[tableKey];
      if (modules is List) {
        for (var item in modules) {
          if (item is Map<String, dynamic>) {
            final modId = item['id']?.toString() ?? item['tracking_module_id']?.toString() ?? 'mod';
            final thumbUrl = item['thumbnail_url'];
            if (thumbUrl is String && thumbUrl.trim().isNotEmpty && _isRemoteUrl(thumbUrl.trim())) {
              tasks.add(_MediaTask(
                url: thumbUrl.trim(),
                category: 'module_thumb',
                id: modId,
                applyLocalPath: (path) => item['thumbnail_url'] = path,
              ));
            }
          }
        }
      }
    }

    return tasks;
  }

  bool _isRemoteUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  String _generateLocalFilename(_MediaTask task) {
    String ext = p.extension(Uri.tryParse(task.url)?.path ?? '');
    if (ext.isEmpty || ext.length > 5) {
      if (task.category.contains('video')) {
        ext = '.mp4';
      } else {
        ext = '.jpg';
      }
    }
    // Clean unique filename: <category>_<id><ext>
    final cleanId = task.id.replaceAll(RegExp(r'[^a-zA-Z0-9_\-]'), '_');
    return '${task.category}_$cleanId$ext';
  }

  /// Downloads all media files for the program and updates in-memory paths.
  Future<MediaDownloadResult> downloadProgramMedia({
    required String programId,
    required Map<String, dynamic> programData,
    required Map<String, dynamic> relatedTables,
    MediaProgressCallback? onProgress,
  }) async {
    final tasks = _collectMediaTasks(
      programData: programData,
      relatedTables: relatedTables,
    );

    if (tasks.isEmpty) {
      onProgress?.call(0, 0, 1.0, 'No media to download');
      return MediaDownloadResult(
        updatedProgramData: programData,
        updatedRelatedTables: relatedTables,
        totalCount: 0,
        successCount: 0,
        failureCount: 0,
      );
    }

    final targetDir = await _getMediaDirectory(programId);
    int completed = 0;
    int successCount = 0;
    int failureCount = 0;

    for (final task in tasks) {
      final filename = _generateLocalFilename(task);
      final filePath = p.join(targetDir, filename);
      final file = File(filePath);

      onProgress?.call(
        completed,
        tasks.length,
        completed / tasks.length,
        filename,
      );

      try {
        final uri = Uri.parse(task.url);
        final response = await _client.get(uri);
        final contentType = (response.headers['content-type'] ?? '').toLowerCase();
        final isHtmlErrorPage = contentType.contains('text/html');
        if (response.statusCode == 200 &&
            response.bodyBytes.isNotEmpty &&
            !(task.category.contains('video') && isHtmlErrorPage)) {
          await file.writeAsBytes(response.bodyBytes);
          task.applyLocalPath(filePath);
          successCount++;
        } else {
          debugPrint('Failed to download ${task.url} (status: ${response.statusCode})');
          failureCount++;
        }
      } catch (e) {
        debugPrint('Error downloading media from ${task.url}: $e');
        failureCount++;
      }

      completed++;
      onProgress?.call(
        completed,
        tasks.length,
        completed / tasks.length,
        filename,
      );
    }

    return MediaDownloadResult(
      updatedProgramData: programData,
      updatedRelatedTables: relatedTables,
      totalCount: tasks.length,
      successCount: successCount,
      failureCount: failureCount,
    );
  }

  /// Downloads all media files (exercise videos, thumbnails, plan & workout media)
  /// for a standalone training plan bundle and updates paths in-place.
  Future<MediaDownloadResult> downloadTrainingPlanMedia({
    required int planId,
    required Map<String, dynamic> planBundle,
    MediaProgressCallback? onProgress,
  }) {
    return downloadProgramMedia(
      programId: 'training_plan_$planId',
      programData: <String, dynamic>{},
      relatedTables: planBundle,
      onProgress: onProgress,
    );
  }

  /// Downloads all media files (exercise videos, thumbnails, workout media)
  /// for a standalone / sample workout bundle and updates paths in-place.
  Future<MediaDownloadResult> downloadWorkoutMedia({
    required int workoutId,
    required Map<String, dynamic> workoutBundle,
    MediaProgressCallback? onProgress,
  }) {
    return downloadProgramMedia(
      programId: 'workout_$workoutId',
      programData: <String, dynamic>{},
      relatedTables: workoutBundle,
      onProgress: onProgress,
    );
  }

  static const Set<String> _videoExtensions = {
    '.mp4',
    '.mov',
    '.m4v',
    '.webm',
    '.mkv',
    '.3gp',
    '.avi',
  };

  static const Set<String> _imageExtensions = {
    '.jpg',
    '.jpeg',
    '.png',
    '.webp',
    '.gif',
    '.bmp',
  };

  static bool _isValidLocalVideoFile(File file) {
    if (!file.existsSync()) return false;
    if (file.lengthSync() <= 0) return false;
    final ext = p.extension(file.path).toLowerCase();
    if (_imageExtensions.contains(ext)) return false;
    return ext.isEmpty || _videoExtensions.contains(ext);
  }

  static bool _isExerciseVideoMatch(File file, String exerciseId) {
    if (!_isValidLocalVideoFile(file)) return false;
    final name = p.basename(file.path).toLowerCase();
    final idLower = exerciseId.toLowerCase();
    return name == 'exercise_video_$idLower.mp4' ||
        name.startsWith('exercise_video_$idLower.');
  }

  /// Resolves the local video file for an exercise across multiple offline fallback strategies:
  /// 1. Direct explicit local path if already valid and existing on disk.
  /// 2. Relative path relative to the current application documents directory.
  /// 3. Path-shifting recovery (handles iOS/Android sandbox UUID shifts across app installs/updates).
  /// 4. Program-specific directory lookup: `media/programs/<programId>/exercise_video_<exerciseId>.*`
  /// 5. Global cache lookup across all program directories in `media/programs/*`
  static Future<File?> resolveLocalExerciseVideo({
    required String exerciseId,
    String? programId,
    String? explicitPath,
    String? baseDirOverride,
  }) async {
    // 1. Direct local path check
    if (explicitPath != null &&
        explicitPath.isNotEmpty &&
        !explicitPath.startsWith('http://') &&
        !explicitPath.startsWith('https://')) {
      final directFile = File(explicitPath);
      if (_isValidLocalVideoFile(directFile)) {
        return directFile;
      }
    }

    try {
      final root = baseDirOverride ?? (await getApplicationDocumentsDirectory()).path;

      // 2. Relative or shifted path check
      if (explicitPath != null &&
          explicitPath.isNotEmpty &&
          !explicitPath.startsWith('http://') &&
          !explicitPath.startsWith('https://')) {
        final relativeFile = File(p.join(root, explicitPath));
        if (_isValidLocalVideoFile(relativeFile)) {
          return relativeFile;
        }

        final mediaPos = explicitPath.indexOf('media${p.separator}programs');
        if (mediaPos != -1) {
          final relPath = explicitPath.substring(mediaPos);
          final recoveredFile = File(p.join(root, relPath));
          if (_isValidLocalVideoFile(recoveredFile)) {
            return recoveredFile;
          }
        }
        final altMediaPos = explicitPath.indexOf('media/programs');
        if (altMediaPos != -1) {
          final relPath = explicitPath.substring(altMediaPos).replaceAll('/', p.separator);
          final recoveredFile = File(p.join(root, relPath));
          if (_isValidLocalVideoFile(recoveredFile)) {
            return recoveredFile;
          }
        }
      }

      // 3. Program-specific directory lookup (strictly exercise_video_<id>.*)
      if (programId != null && programId.isNotEmpty && programId != '0') {
        final progDir = Directory(p.join(root, 'media', 'programs', programId));
        if (progDir.existsSync()) {
          final matches = progDir
              .listSync()
              .whereType<File>()
              .where((f) => _isExerciseVideoMatch(f, exerciseId));
          if (matches.isNotEmpty) {
            return matches.first;
          }
        }
      }

      // 4. Global search across all downloaded program/plan/workout directories
      final baseMediaDir = Directory(p.join(root, 'media', 'programs'));
      if (baseMediaDir.existsSync()) {
        for (final progEntity in baseMediaDir.listSync()) {
          if (progEntity is Directory) {
            final matches = progEntity
                .listSync()
                .whereType<File>()
                .where((f) => _isExerciseVideoMatch(f, exerciseId));
            if (matches.isNotEmpty) {
              return matches.first;
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Error resolving local exercise video: $e');
    }

    return null;
  }
}

class _MediaTask {
  final String url;
  final String category;
  final String id;
  final void Function(String localPath) applyLocalPath;

  _MediaTask({
    required this.url,
    required this.category,
    required this.id,
    required this.applyLocalPath,
  });
}
