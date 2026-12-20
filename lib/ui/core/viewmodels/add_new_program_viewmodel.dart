import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/services/media_download_service.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';

class AddNewProgramViewModel extends ChangeNotifier {
  final FitnessRepository _fitnessRepository;
  final LocalStorageService _localStorageService;
  final SupabaseSyncRepository? syncRepository;
  final SupabaseClient? supabaseClient;
  final MediaDownloadService? mediaDownloadService;

  AddNewProgramViewModel(
    this._fitnessRepository,
    this._localStorageService, {
    this.syncRepository,
    this.supabaseClient,
    this.mediaDownloadService,
  });

  SupabaseSyncRepository get _syncRepo => syncRepository ?? SupabaseSyncRepository();
  SupabaseClient get _supabase => supabaseClient ?? Supabase.instance.client;
  MediaDownloadService get _mediaDownloadService => mediaDownloadService ?? MediaDownloadService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isDownloadingMedia = false;
  bool get isDownloadingMedia => _isDownloadingMedia;

  double _downloadProgress = 0.0;
  double get downloadProgress => _downloadProgress;

  String _downloadStatus = '';
  String get downloadStatus => _downloadStatus;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  CatalogFitnessProgram? _activatedProgram;
  CatalogFitnessProgram? get activatedProgram => _activatedProgram;

  Future<bool> activateAndDownload({
    required String email,
    required String code,
  }) async {
    final cleanEmail = email.trim();
    final cleanCode = code.trim();

    if (cleanEmail.isEmpty || cleanCode.isEmpty) {
      _errorMessage = 'Please enter both email and activation code.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    _activatedProgram = null;
    notifyListeners();

    try {
      // 1. Fetch activation code record from Supabase
      final codeResponse = await _supabase
          .from('activation_codes')
          .select()
          .eq('code', cleanCode)
          .eq('recipient_email', cleanEmail)
          .maybeSingle();

      if (codeResponse == null) {
        _errorMessage = 'Invalid code or email.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final status = codeResponse['status'];
      if (status != 'pending' && status != 'redeemed') {
        _errorMessage = 'This code is invalid or expired.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final itemId = codeResponse['item_id'].toString();
      final itemType = codeResponse['item_type'] as String;
      final acquisitionType = codeResponse['acquisition_type'] as String? ?? 'purchased';

      // 2. Redeem the code via test_redeem_code RPC if still pending
      if (status == 'pending') {
        final rpcResponse = await _supabase.rpc('test_redeem_code', params: {
          'p_code': cleanCode,
          'p_email': cleanEmail,
        });

        final isSuccess = rpcResponse != null && rpcResponse['success'] == true;
        if (!isSuccess) {
          _errorMessage = rpcResponse != null ? rpcResponse['message'] : 'Failed to redeem code.';
          _isLoading = false;
          notifyListeners();
          return false;
        }
      }

      // 3. Download the specific program as UserFitnessProgram and set executionStatus to Draft
      if (itemType == 'catalog_fitness_programs' ||
          itemType == 'fitness_programs' ||
          itemType == 'cat_fit_programs') {
        final rawMap = await _syncRepo.fetchSingleFitnessProgramRaw(itemId);
        if (rawMap != null) {
          final userProgram = UserFitnessProgram.fromRaw(
            rawMap,
            acquisitionType: acquisitionType,
            executionStatus: 'Draft',
            startDate: DateTime.now(),
          );

          // Save strongly-typed UserFitnessProgram summary into ownership box
          await _localStorageService.saveUserFitnessProgram(userProgram);

          // Download all 13 related tables for this program
          final parsedProgramId = int.tryParse(itemId) ?? userProgram.id;
          final relatedTables = await _syncRepo.downloadCompleteFitnessProgramData(parsedProgramId);

          // Download all associated videos and images locally
          _isDownloadingMedia = true;
          _downloadProgress = 0.0;
          _downloadStatus = 'Starting media download...';
          notifyListeners();

          final mediaResult = await _mediaDownloadService.downloadProgramMedia(
            programId: itemId,
            programData: userProgram.toJson(),
            relatedTables: relatedTables,
            onProgress: (completed, total, progress, currentItem) {
              _downloadProgress = progress;
              _downloadStatus = total > 0 ? '$completed / $total' : '';
              notifyListeners();
            },
          );

          // Save complete program bundle into program box with local file paths
          await _localStorageService.saveProgramBundle(
            itemId,
            programData: mediaResult.updatedProgramData,
            relatedTables: mediaResult.updatedRelatedTables,
          );

          // Save raw program to FitnessRepository and notify listeners ONLY AFTER
          // the bundle and all related tables are completely saved in local storage.
          final currentRaw = _localStorageService.getRawFitnessPrograms();
          final updatedRaw = currentRaw.where((p) => p['id'].toString() != itemId).toList()..add(rawMap);
          await _fitnessRepository.saveRawFitnessPrograms(updatedRaw);

          _isDownloadingMedia = false;
          _downloadProgress = 1.0;
          _downloadStatus = '';

          final currentLang = _localStorageService.getContentLanguage() ?? 'en';
          _activatedProgram = SupabaseSyncRepository.parseFitnessProgramFromRaw(rawMap, currentLang);
        }
      } else if (itemType == 'training_plans' || itemType == 'cat_fit_training_plans') {
        final parsedPlanId = int.tryParse(itemId);
        if (parsedPlanId != null) {
          final planData = await _syncRepo.downloadStandaloneTrainingPlan(parsedPlanId);

          _isDownloadingMedia = true;
          _downloadProgress = 0.0;
          _downloadStatus = 'Starting media download...';
          notifyListeners();

          final mediaResult = await _mediaDownloadService.downloadTrainingPlanMedia(
            planId: parsedPlanId,
            planBundle: planData,
            onProgress: (completed, total, progress, currentItem) {
              _downloadProgress = progress;
              _downloadStatus = total > 0 ? '$completed / $total' : '';
              notifyListeners();
            },
          );
          final updatedPlanData = mediaResult.updatedRelatedTables;

          await _localStorageService.saveStandaloneTrainingPlan(parsedPlanId, updatedPlanData);
          await _fitnessRepository.saveStandaloneTrainingPlan(parsedPlanId, updatedPlanData);

          _isDownloadingMedia = false;
          _downloadProgress = 1.0;
          _downloadStatus = '';

          final planMap = updatedPlanData['training_plan'] as Map<String, dynamic>?;

          // Save slim 14-field ownership summary into my_trainingplans_box
          final planSummary = LocalStorageService.buildTrainingPlanBoxRecord({
            'id': parsedPlanId,
            'training_plan_id': parsedPlanId,
            'dimension': 'fitness',
            'dimension_id': 2,
            'plan_name': planMap?['plan_name'] ?? 'Training Plan',
            'summary': planMap?['summary'] ?? '',
            'training_modalities': planMap?['training_modalities'] ?? const <String>[],
            'difficulty_level': planMap?['difficulty_level'] ?? '',
            'primary_goals': planMap?['primary_goals'] ?? const <String>[],
            'execution_status': 'Draft',
            'acquisition_type': acquisitionType,
            'start_date': formatDateYmd(DateTime.now()),
            'duration_weeks_min': planMap?['duration_weeks_min'],
            'final_date': null,
          });
          await _localStorageService.saveMyTrainingPlan(parsedPlanId.toString(), planSummary);
          await _fitnessRepository.saveMyTrainingPlan(parsedPlanId.toString(), planSummary);

          if (planMap != null) {
            _activatedProgram = CatalogFitnessProgram(
              fitnessProgramId: parsedPlanId,
              programName: planMap['plan_name'] as String? ?? 'Training Plan',
              difficultyLevel: planMap['difficulty_level'] as String? ?? '',
              summary: planMap['summary'] as String? ?? '',
              rawStatus: 'available',
            );
          }
        }
      } else if (itemType == 'workouts' || itemType == 'cat_fit_workouts') {
        final parsedWorkoutId = int.tryParse(itemId);
        if (parsedWorkoutId != null) {
          final workoutData = await _syncRepo.downloadFreeSampleWorkout(parsedWorkoutId);

          _isDownloadingMedia = true;
          _downloadProgress = 0.0;
          _downloadStatus = 'Starting media download...';
          notifyListeners();

          final mediaResult = await _mediaDownloadService.downloadWorkoutMedia(
            workoutId: parsedWorkoutId,
            workoutBundle: workoutData,
            onProgress: (completed, total, progress, currentItem) {
              _downloadProgress = progress;
              _downloadStatus = total > 0 ? '$completed / $total' : '';
              notifyListeners();
            },
          );
          final updatedWorkoutData = mediaResult.updatedRelatedTables;

          await _localStorageService.saveSampleWorkout(parsedWorkoutId, updatedWorkoutData);
          await _fitnessRepository.saveSampleWorkout(parsedWorkoutId, updatedWorkoutData);

          _isDownloadingMedia = false;
          _downloadProgress = 1.0;
          _downloadStatus = '';

          final workoutMap = updatedWorkoutData['workout'] as Map<String, dynamic>?;

          // Save slim 14-field ownership summary into my_workouts_box
          final workoutSummary = LocalStorageService.buildWorkoutBoxRecord({
            'id': parsedWorkoutId,
            'workout_id': parsedWorkoutId,
            'dimension': 'fitness',
            'dimension_id': 2,
            'workout_name': workoutMap?['workout_name'] ?? workoutMap?['name'] ?? 'Workout',
            'summary': workoutMap?['summary'] ?? '',
            'training_modalities': workoutMap?['training_modalities'] ?? const <String>[],
            'difficulty_level': workoutMap?['difficulty_level'] ?? 'beginner',
            'primary_goals': workoutMap?['primary_goals'] ?? const <String>[],
            'execution_status': 'Draft',
            'acquisition_type': workoutMap?['is_free_sample'] == true ? 'sample' : acquisitionType,
            'start_date': formatDateYmd(DateTime.now()),
            'estimated_duration_minutes': workoutMap?['estimated_duration_minutes'],
            'final_date': null,
          });
          await _localStorageService.saveMyWorkout(parsedWorkoutId.toString(), workoutSummary);
          await _fitnessRepository.saveMyWorkout(parsedWorkoutId.toString(), workoutSummary);

          if (workoutMap != null) {
            _activatedProgram = CatalogFitnessProgram(
              fitnessProgramId: parsedWorkoutId,
              programName: workoutMap['workout_name'] as String? ?? workoutMap['name'] as String? ?? 'Workout',
              difficultyLevel: workoutMap['difficulty_level'] as String? ?? '',
              summary: workoutMap['summary'] as String? ?? '',
              rawStatus: 'available',
            );
          }
        }
      }

      _isLoading = false;
      _isDownloadingMedia = false;
      notifyListeners();
      return _activatedProgram != null;
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
      _isLoading = false;
      _isDownloadingMedia = false;
      notifyListeners();
      return false;
    }
  }
}
