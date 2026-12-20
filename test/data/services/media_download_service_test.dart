import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;
import 'package:life_system/data/services/media_download_service.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('media_download_test_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('downloadProgramMedia downloads all assets and updates URLs to local file paths', () async {
    final mockClient = MockClient((request) async {
      if (request.url.toString() == 'https://example.com/prog_video.mp4') {
        return http.Response.bytes(Uint8List.fromList([1, 2, 3, 4]), 200);
      }
      if (request.url.toString() == 'https://example.com/ex1_video.mp4') {
        return http.Response.bytes(Uint8List.fromList([5, 6, 7, 8]), 200);
      }
      if (request.url.toString() == 'https://example.com/ex1_thumb.jpg') {
        return http.Response.bytes(Uint8List.fromList([9, 10]), 200);
      }
      return http.Response('Not Found', 404);
    });

    final service = MediaDownloadService(
      client: mockClient,
      baseDirOverride: tempDir.path,
    );

    final programData = <String, dynamic>{
      'id': 101,
      'title': 'Test Program',
      'media_url': 'https://example.com/prog_video.mp4',
    };

    final relatedTables = <String, dynamic>{
      'exercises': [
        {
          'exercise_id': 501,
          'exercise_name': 'Push Up',
          'media_url': 'https://example.com/ex1_video.mp4',
          'thumbnail_url': 'https://example.com/ex1_thumb.jpg',
        }
      ],
    };

    final progressHistory = <double>[];
    final result = await service.downloadProgramMedia(
      programId: '101',
      programData: programData,
      relatedTables: relatedTables,
      onProgress: (completed, total, progress, item) {
        progressHistory.add(progress);
      },
    );

    expect(result.totalCount, 3);
    expect(result.successCount, 3);
    expect(result.failureCount, 0);

    // Verify program media_url is updated to a local path that exists on disk
    final localProgPath = programData['media_url'] as String;
    expect(localProgPath.startsWith('http'), isFalse);
    expect(File(localProgPath).existsSync(), isTrue);

    // Verify exercise media_url and thumbnail_url are updated and exist on disk
    final ex = (relatedTables['exercises'] as List).first as Map<String, dynamic>;
    final localExVideo = ex['media_url'] as String;
    final localExThumb = ex['thumbnail_url'] as String;

    expect(localExVideo.startsWith('http'), isFalse);
    expect(File(localExVideo).existsSync(), isTrue);
    expect(localExThumb.startsWith('http'), isFalse);
    expect(File(localExThumb).existsSync(), isTrue);

    expect(progressHistory.isNotEmpty, isTrue);
    expect(progressHistory.last, 1.0);
  });

  test('downloadProgramMedia applies graceful failure policy when individual download fails', () async {
    final mockClient = MockClient((request) async {
      if (request.url.toString() == 'https://example.com/success_video.mp4') {
        return http.Response.bytes(Uint8List.fromList([1, 2, 3]), 200);
      }
      return http.Response('Server Error', 500);
    });

    final service = MediaDownloadService(
      client: mockClient,
      baseDirOverride: tempDir.path,
    );

    final programData = <String, dynamic>{
      'id': 102,
      'media_url': 'https://example.com/fail_video.mp4',
    };

    final relatedTables = <String, dynamic>{
      'exercises': [
        {
          'exercise_id': 601,
          'media_url': 'https://example.com/success_video.mp4',
        }
      ],
    };

    final result = await service.downloadProgramMedia(
      programId: '102',
      programData: programData,
      relatedTables: relatedTables,
    );

    expect(result.totalCount, 2);
    expect(result.successCount, 1);
    expect(result.failureCount, 1);

    // Failed program media URL remains unchanged (remote fallback)
    expect(programData['media_url'], 'https://example.com/fail_video.mp4');

    // Succeeded exercise media URL was converted to local path and exists
    final ex = (relatedTables['exercises'] as List).first as Map<String, dynamic>;
    expect(ex['media_url'].toString().startsWith('http'), isFalse);
    expect(File(ex['media_url'] as String).existsSync(), isTrue);
  });

  test('downloadProgramMedia handles empty media gracefully', () async {
    final service = MediaDownloadService(baseDirOverride: tempDir.path);
    final result = await service.downloadProgramMedia(
      programId: '103',
      programData: {'id': 103},
      relatedTables: {'exercises': []},
    );

    expect(result.totalCount, 0);
    expect(result.successCount, 0);
    expect(result.failureCount, 0);
  });

  group('MediaDownloadService.resolveLocalExerciseVideo', () {
    test('resolves direct file if explicitPath exists', () async {
      final directFile = File('${tempDir.path}/test_direct.mp4');
      await directFile.writeAsString('video_bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '10',
        explicitPath: directFile.path,
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNotNull);
      expect(resolved!.path, directFile.path);
    });

    test('resolves relative path and shifted sandbox paths', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', '1'));
      await progDir.create(recursive: true);
      final videoFile = File(p.join(progDir.path, 'exercise_video_10.mp4'));
      await videoFile.writeAsString('bytes');

      // Shifted iOS UUID path
      const staleIosPath = '/var/mobile/Containers/Data/Application/OLD-UUID/Documents/media/programs/1/exercise_video_10.mp4';
      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '10',
        programId: '1',
        explicitPath: staleIosPath,
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNotNull);
      expect(resolved!.existsSync(), isTrue);
      expect(p.normalize(resolved.path), p.normalize(videoFile.path));
    });

    test('resolves file in program directory even if explicitPath is remote URL', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', '42'));
      await progDir.create(recursive: true);
      final videoFile = File(p.join(progDir.path, 'exercise_video_77.mp4'));
      await videoFile.writeAsString('bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '77',
        programId: '42',
        explicitPath: 'https://example.com/remote_video.mp4',
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNotNull);
      expect(resolved!.existsSync(), isTrue);
      expect(p.normalize(resolved.path), p.normalize(videoFile.path));
    });

    test('resolves file globally across other program directories when programId is unknown', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', '99'));
      await progDir.create(recursive: true);
      final videoFile = File(p.join(progDir.path, 'exercise_video_88.mp4'));
      await videoFile.writeAsString('bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '88',
        programId: null,
        explicitPath: null,
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNotNull);
      expect(resolved!.existsSync(), isTrue);
      expect(p.normalize(resolved.path), p.normalize(videoFile.path));
    });

    test('returns null when no local file exists and path is remote', () async {
      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '999',
        programId: '1',
        explicitPath: 'https://example.com/missing.mp4',
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNull);
    });

    test('should not match exercise_video_10.mp4 when looking up exerciseId 1', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', '1'));
      await progDir.create(recursive: true);
      final videoFile = File(p.join(progDir.path, 'exercise_video_10.mp4'));
      await videoFile.writeAsString('bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '1',
        programId: '1',
        explicitPath: 'https://example.com/missing_1.mp4',
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNull);
    });

    test('should ignore thumbnails and pick only exercise_video file when both exist', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', '1'));
      await progDir.create(recursive: true);
      final exThumb = File(p.join(progDir.path, 'exercise_thumb_1.jpg'));
      final workoutThumb = File(p.join(progDir.path, 'workout_thumb_1.jpg'));
      final exVideo = File(p.join(progDir.path, 'exercise_video_1.mp4'));
      await exThumb.writeAsString('jpg_bytes');
      await workoutThumb.writeAsString('jpg_bytes');
      await exVideo.writeAsString('mp4_bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '1',
        programId: '1',
        explicitPath: 'https://example.com/ex1.mp4',
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNotNull);
      expect(p.basename(resolved!.path), 'exercise_video_1.mp4');
    });

    test('should return null instead of a thumbnail jpg when only thumbnail exists', () async {
      final progDir = Directory(p.join(tempDir.path, 'media', 'programs', 'workout_1'));
      await progDir.create(recursive: true);
      final exThumb = File(p.join(progDir.path, 'exercise_thumb_5.jpg'));
      final workoutThumb = File(p.join(progDir.path, 'workout_thumb_5.jpg'));
      await exThumb.writeAsString('jpg_bytes');
      await workoutThumb.writeAsString('jpg_bytes');

      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '5',
        programId: 'workout_1',
        explicitPath: 'https://example.com/ex5.mp4',
        baseDirOverride: tempDir.path,
      );

      expect(resolved, isNull);
    });
  });

  group('MediaDownloadService standalone training plan & workout media', () {
    test('should download exercise, plan, and workout media for standalone training plan', () async {
      final mockClient = MockClient((request) async {
        return http.Response.bytes(Uint8List.fromList([1, 2, 3, 4]), 200);
      });

      final service = MediaDownloadService(
        client: mockClient,
        baseDirOverride: tempDir.path,
      );

      final planBundle = <String, dynamic>{
        'training_plan': {
          'training_plan_id': 7,
          'plan_name': 'Strength 101',
          'thumbnail_url': 'https://example.com/plan_thumb.jpg',
        },
        'workouts': [
          {
            'workout_id': 20,
            'media_url': 'https://example.com/workout_preview.mp4',
          },
        ],
        'exercises': [
          {
            'exercise_id': 5,
            'media_url': 'https://example.com/squat.mp4',
            'thumbnail_url': 'https://example.com/squat.jpg',
          },
        ],
      };

      final result = await service.downloadTrainingPlanMedia(
        planId: 7,
        planBundle: planBundle,
      );

      expect(result.totalCount, 4);
      expect(result.successCount, 4);
      expect(result.failureCount, 0);

      final ex = (planBundle['exercises'] as List).first as Map<String, dynamic>;
      expect(File(ex['media_url'] as String).existsSync(), isTrue);
      expect(File(ex['thumbnail_url'] as String).existsSync(), isTrue);
      expect(File((planBundle['training_plan'] as Map)['thumbnail_url'] as String).existsSync(), isTrue);
      expect(File(((planBundle['workouts'] as List).first as Map)['media_url'] as String).existsSync(), isTrue);

      // Verify offline resolution finds the video even without programId
      final resolved = await MediaDownloadService.resolveLocalExerciseVideo(
        exerciseId: '5',
        explicitPath: ex['media_url'] as String,
        baseDirOverride: tempDir.path,
      );
      expect(resolved, isNotNull);
      expect(resolved!.existsSync(), isTrue);
    });

    test('should download exercise and workout media for standalone workout', () async {
      final mockClient = MockClient((request) async {
        return http.Response.bytes(Uint8List.fromList([9, 8, 7]), 200);
      });

      final service = MediaDownloadService(
        client: mockClient,
        baseDirOverride: tempDir.path,
      );

      final workoutBundle = <String, dynamic>{
        'workout': {
          'workout_id': 33,
          'workout_name': 'Full Body Sample',
          'thumbnail_url': 'https://example.com/w33.jpg',
        },
        'exercises': [
          {
            'exercise_id': 12,
            'media_url': 'https://example.com/ex12.mp4',
          },
        ],
      };

      final result = await service.downloadWorkoutMedia(
        workoutId: 33,
        workoutBundle: workoutBundle,
      );

      expect(result.totalCount, 2);
      expect(result.successCount, 2);
      expect(result.failureCount, 0);

      final ex = (workoutBundle['exercises'] as List).first as Map<String, dynamic>;
      expect(File(ex['media_url'] as String).existsSync(), isTrue);
      expect(File((workoutBundle['workout'] as Map)['thumbnail_url'] as String).existsSync(), isTrue);
    });
  });
}
