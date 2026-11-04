import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';

class OnboardingViewModel extends ChangeNotifier {
  final LocalStorageService _localStorageService;
  final SupabaseClient _supabase = Supabase.instance.client;

  OnboardingViewModel(this._localStorageService);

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

      // 2. Call the test_redeem_code RPC
      final rpcResponse = await _supabase.rpc('test_redeem_code', params: {
        'p_code': code,
        'p_email': email,
      });

      if (rpcResponse != null && rpcResponse['success'] == true) {
        // 3. Download the program content
        Map<String, dynamic> programData = {};
        
        final lang = _localStorageService.getContentLanguage() ?? 'en';
        final syncRepo = SupabaseSyncRepository();
        
        if (itemType == 'catalog_fitness_programs') {
          final program = await syncRepo.fetchSingleFitnessProgram(itemId, lang);
          if (program != null) programData = program.toJson();
        } else if (itemType == 'catalog_improv_programs') {
          final program = await syncRepo.fetchSingleImprovProgram(itemId, lang);
          if (program != null) programData = program.toJson();
        } else if (itemType == 'catalog_improv_paths') {
          final path = await syncRepo.fetchSingleImprovPath(itemId, lang);
          if (path != null) programData = path.toJson();
        }

        // 4. Save to Local Storage
        await _localStorageService.saveMyProgram(itemId, {
          'id': itemId,
          'item_type': itemType,
          'title': programData['name'] ?? 'Downloaded Program',
        });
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
    notifyListeners();
  }
}
