import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/services/media_download_service.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';

class OnboardingViewModel extends ChangeNotifier {
  final LocalStorageService _localStorageService;
  final MediaDownloadService? mediaDownloadService;
  final SupabaseClient _supabase = Supabase.instance.client;

  OnboardingViewModel(
    this._localStorageService, {
    this.mediaDownloadService,
  });

  MediaDownloadService get _mediaDownloadService =>
      mediaDownloadService ?? MediaDownloadService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> submitActivationCode(String email, String code) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Fetch the activation code to get the item_id and item_type
      final codeResponse = await _supabase
          .from('activation_codes')
          .select()
          .eq('code', code)
          .eq('recipient_email', email)
          .maybeSingle();

      if (codeResponse == null) {
        _errorMessage = "Invalid code or email.";
        _isLoading = false;
        notifyListeners();
        return false;
      }

      if (codeResponse['status'] != 'pending') {
        _errorMessage = "This code has already been redeemed.";
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final itemId = codeResponse['item_id'].toString();
      final itemType = codeResponse['item_type'] as String;
      final acquisitionType = codeResponse['acquisition_type'] as String? ?? 'purchased';

      // 2. Call the test_redeem_code RPC
      final rpcResponse = await _supabase.rpc('test_redeem_code', params: {
        'p_code': code,
        'p_email': email,
      });

      if (rpcResponse != null && rpcResponse['success'] == true) {
        // 3. Download the program content
        Map<String, dynamic> programData = {};
        String dimension = 'fitness';
        int dimensionId = 2;
        const String executionStatus = 'Draft';
        
        final lang = _localStorageService.getContentLanguage() ?? 'en';
        final syncRepo = SupabaseSyncRepository();
        
        final normalizedType = itemType.trim().toLowerCase();

        if (normalizedType == 'catalog_fitness_programs' ||
            normalizedType == 'fitness_programs' ||
            normalizedType == 'cat_fit_programs') {
          dimension = 'fitness';
          dimensionId = 2;
          final rawMap = await syncRepo.fetchSingleFitnessProgramRaw(itemId);
          if (rawMap != null) {
            final userProgram = UserFitnessProgram.fromRaw(
              rawMap,
              acquisitionType: acquisitionType,
              executionStatus: executionStatus,
              startDate: DateTime.now(),
            );
            await _localStorageService.saveUserFitnessProgram(userProgram);
            final parsedProgramId = int.tryParse(itemId) ?? userProgram.id;
            final relatedTables = await syncRepo.downloadCompleteFitnessProgramData(parsedProgramId);
            final mediaResult = await _mediaDownloadService.downloadProgramMedia(
              programId: itemId,
              programData: userProgram.toJson(),
              relatedTables: relatedTables,
            );
            await _localStorageService.saveProgramBundle(
              itemId,
              programData: mediaResult.updatedProgramData,
              relatedTables: mediaResult.updatedRelatedTables,
            );
            await _localStorageService.setHasCompletedOnboarding(true);

            _isLoading = false;
            notifyListeners();
            return true;
          }
          _isLoading = false;
          notifyListeners();
          return false;
        } else if (normalizedType == 'training_plans' ||
            normalizedType == 'cat_fit_training_plans' ||
            normalizedType == 'training_plan') {
          final parsedPlanId = int.tryParse(itemId);
          if (parsedPlanId != null) {
            final planData = await syncRepo.downloadStandaloneTrainingPlan(parsedPlanId);
            final mediaResult = await _mediaDownloadService.downloadTrainingPlanMedia(
              planId: parsedPlanId,
              planBundle: planData,
            );
            final updatedPlanData = mediaResult.updatedRelatedTables;
            await _localStorageService.saveStandaloneTrainingPlan(parsedPlanId, updatedPlanData);
            final planMap = updatedPlanData['training_plan'] as Map<String, dynamic>?;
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
              'execution_status': executionStatus,
              'acquisition_type': acquisitionType,
              'start_date': formatDateYmd(DateTime.now()),
              'duration_weeks_min': planMap?['duration_weeks_min'],
              'final_date': null,
            });
            await _localStorageService.saveMyTrainingPlan(parsedPlanId.toString(), planSummary);
            await _localStorageService.setHasCompletedOnboarding(true);

            _isLoading = false;
            notifyListeners();
            return true;
          }
          _isLoading = false;
          notifyListeners();
          return false;
        } else if (normalizedType == 'workouts' ||
            normalizedType == 'cat_fit_workouts' ||
            normalizedType == 'workout' ||
            normalizedType == 'sample_workout' ||
            normalizedType == 'sample_workouts' ||
            normalizedType == 'free_sample_workout') {
          final parsedWorkoutId = int.tryParse(itemId);
          if (parsedWorkoutId != null) {
            final workoutData = await syncRepo.downloadFreeSampleWorkout(parsedWorkoutId);
            final mediaResult = await _mediaDownloadService.downloadWorkoutMedia(
              workoutId: parsedWorkoutId,
              workoutBundle: workoutData,
            );
            final updatedWorkoutData = mediaResult.updatedRelatedTables;
            await _localStorageService.saveSampleWorkout(parsedWorkoutId, updatedWorkoutData);
            final workoutMap = updatedWorkoutData['workout'] as Map<String, dynamic>?;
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
              'execution_status': executionStatus,
              'acquisition_type': workoutMap?['is_free_sample'] == true ? 'sample' : acquisitionType,
              'start_date': formatDateYmd(DateTime.now()),
              'estimated_duration_minutes': workoutMap?['estimated_duration_minutes'],
              'final_date': null,
            });
            await _localStorageService.saveMyWorkout(parsedWorkoutId.toString(), workoutSummary);
            await _localStorageService.setHasCompletedOnboarding(true);

            _isLoading = false;
            notifyListeners();
            return true;
          }
          _isLoading = false;
          notifyListeners();
          return false;
        } else if (normalizedType == 'catalog_improv_programs') {
          dimension = 'mental';
          dimensionId = 1;
          final program = await syncRepo.fetchSingleImprovProgram(itemId, lang);
          if (program != null) programData = program.toJson();
        } else if (normalizedType == 'catalog_improv_paths') {
          dimension = 'mental';
          dimensionId = 1;
          final path = await syncRepo.fetchSingleImprovPath(itemId, lang);
          if (path != null) programData = path.toJson();
        } else {
          _errorMessage = 'Unsupported item type: $itemType';
          _isLoading = false;
          notifyListeners();
          return false;
        }

        // 4. Save to Local Storage with strongly-typed UserFitnessProgram
        final parsedId = int.tryParse(itemId) ?? 0;
        final userProgram = UserFitnessProgram(
          id: parsedId,
          fitnessProgramId: parsedId,
          dimension: dimension,
          dimensionId: dimensionId,
          itemType: itemType,
          title: programData['name'] as String? ?? 'Downloaded Program',
          executionStatus: executionStatus,
          acquisitionType: acquisitionType,
          startDate: DateTime.now(),
        );
        await _localStorageService.saveUserFitnessProgram(userProgram);
        await _localStorageService.saveProgramContent(itemId, programData);
        await _localStorageService.setHasCompletedOnboarding(true);

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = rpcResponse != null ? rpcResponse['message'] : "Failed to redeem code.";
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = "An error occurred: $e";
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> skipOnboarding() async {
    await _localStorageService.setHasCompletedOnboarding(true);
  }
}
