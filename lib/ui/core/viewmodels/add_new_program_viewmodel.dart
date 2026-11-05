import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';
import 'package:vita_pilot/domain/models/execution_status.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';

class AddNewProgramViewModel extends ChangeNotifier {
  final FitnessRepository _fitnessRepository;
  final LocalStorageService _localStorageService;
  final SupabaseSyncRepository? syncRepository;
  final SupabaseClient? supabaseClient;

  AddNewProgramViewModel(
    this._fitnessRepository,
    this._localStorageService, {
    this.syncRepository,
    this.supabaseClient,
  });

  SupabaseSyncRepository get _syncRepo => syncRepository ?? SupabaseSyncRepository();
  SupabaseClient get _supabase => supabaseClient ?? Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  FitnessProgram? _activatedProgram;
  FitnessProgram? get activatedProgram => _activatedProgram;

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

      // 3. Download the specific program and set executionStatus to active
      if (itemType == 'catalog_fitness_programs') {
        final program = await _syncRepo.fetchSingleFitnessProgram(itemId, 'en');
        if (program != null) {
          final activeProgram = program.copyWith(
            executionStatus: ExecutionStatus.active,
            startDate: DateTime.now(),
          );
          _activatedProgram = activeProgram;

          // Save to FitnessRepository for instant display in Vita-Fitness
          final current = _fitnessRepository.getLocalFitnessPrograms();
          final updated = current.where((p) => p.id != activeProgram.id).toList()..add(activeProgram);
          await _fitnessRepository.saveFitnessPrograms(updated);

          // Save offline content copy with dimension and execution status
          await _localStorageService.saveMyProgram(itemId, {
            'id': itemId,
            'dimension': 'fitness',
            'dimension_id': 2,
            'item_type': itemType,
            'title': activeProgram.name,
            'execution_status': activeProgram.executionStatus?.name ?? 'active',
          });
          await _localStorageService.saveProgramContent(itemId, activeProgram.toJson());
        }
      }

      _isLoading = false;
      notifyListeners();
      return _activatedProgram != null;
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
