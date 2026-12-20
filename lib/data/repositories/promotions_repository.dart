import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/program_promotion.dart';

class PromotionsRepository extends ChangeNotifier {
  final LocalStorageService _localStorageService;
  final SupabaseClient? _clientOverride;

  PromotionsRepository(
    this._localStorageService, {
    SupabaseClient? client,
  }) : _clientOverride = client;

  SupabaseClient? get _client {
    if (_clientOverride != null) return _clientOverride;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  /// Determines whether promotions should be active.
  /// Free users (those who haven't purchased any program) must always receive promotions.
  bool get effectivePromotionsEnabled {
    if (!_localStorageService.hasPurchasedPrograms()) return true;
    return _localStorageService.getPromotionsEnabled();
  }

  /// Fetches active promotional programs from Supabase and caches up to 2 per dimension.
  /// If promotions are disabled by a paying user in settings, skips the network pull.
  Future<List<ProgramPromotion>> fetchAndCachePromotions({DateTime? nowOverride}) async {
    if (!effectivePromotionsEnabled) {
      await _localStorageService.clearPromotions();
      notifyListeners();
      return [];
    }

    final client = _client;
    if (client == null) {
      return getCachedPromotions();
    }

    try {
      final now = nowOverride ?? DateTime.now();

      // Retrieve IDs of programs already owned/enrolled by the user
      final ownedPrograms = _localStorageService.getMyPrograms();
      final fitnessPrograms = _localStorageService.getFitnessPrograms();
      final Set<int> ownedIds = {};

      for (final p in ownedPrograms) {
        final id = p['id'] ?? p['program_id'];
        if (id != null) {
          final parsed = int.tryParse(id.toString());
          if (parsed != null) ownedIds.add(parsed);
        }
      }
      for (final p in fitnessPrograms) {
        final id = p['id'];
        if (id != null) {
          final parsed = int.tryParse(id.toString());
          if (parsed != null) ownedIds.add(parsed);
        }
      }

      final response = await client
          .from('program_promotions')
          .select()
          .eq('is_active', true)
          .order('priority', ascending: false)
          .order('id', ascending: true);

      final List<ProgramPromotion> allValid = [];
      for (final row in response as List<dynamic>) {
        final promo = ProgramPromotion.fromJson(row as Map<String, dynamic>);

        // Filter out if user already owns the program
        if (ownedIds.contains(promo.programId)) continue;

        // Verify scheduling constraints
        if (promo.startDate != null && now.isBefore(promo.startDate!)) continue;
        if (promo.endDate != null && now.isAfter(promo.endDate!)) continue;

        allValid.add(promo);
      }

      // Group by dimension_id, selecting at most 2 per dimension
      final Map<int, List<ProgramPromotion>> byDimension = {};
      for (final promo in allValid) {
        final list = byDimension.putIfAbsent(promo.dimensionId, () => []);
        if (list.length < 2) {
          list.add(promo);
        }
      }

      final List<ProgramPromotion> selected = [];
      byDimension.forEach((_, list) {
        selected.addAll(list);
      });

      await _localStorageService.savePromotions(
        selected.map((p) => p.toJson()).toList(),
      );

      notifyListeners();
      return selected;
    } catch (e) {
      debugPrint('Error fetching promotions from Supabase: $e');
      return getCachedPromotions();
    }
  }

  /// Returns all promotions currently held in local storage
  List<ProgramPromotion> getCachedPromotions() {
    return _localStorageService
        .getCachedPromotions()
        .map((m) => ProgramPromotion.fromJson(m))
        .toList();
  }

  /// Returns cached promotions for a specific dimension (up to 2)
  List<ProgramPromotion> getCachedPromotionsByDimension(int dimensionId) {
    return _localStorageService
        .getCachedPromotionsByDimension(dimensionId)
        .map((m) => ProgramPromotion.fromJson(m))
        .toList();
  }

  /// Randomly selects 1 cached promotion for the given dimension
  ProgramPromotion? getRandomPromotionForDimension(int dimensionId, {Random? randomOverride}) {
    if (!effectivePromotionsEnabled) return null;

    final list = getCachedPromotionsByDimension(dimensionId);
    if (list.isEmpty) return null;
    if (list.length == 1) return list.first;

    final rng = randomOverride ?? Random();
    return list[rng.nextInt(list.length)];
  }

  /// Clears local cache when promotions are disabled
  Future<void> clearLocalPromotions() async {
    await _localStorageService.clearPromotions();
    notifyListeners();
  }
}

