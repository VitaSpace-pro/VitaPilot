import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';

class FakeLocalStorageServiceForPromos extends LocalStorageService {
  bool promotionsEnabled = true;
  bool isPurchased = true;
  List<Map<String, dynamic>> cachedPromotions = [];
  List<Map<String, dynamic>> myPrograms = [];
  List<Map<String, dynamic>> fitnessPrograms = [];

  @override
  bool getPromotionsEnabled() => promotionsEnabled;

  @override
  bool hasPurchasedPrograms() => isPurchased;

  @override
  Future<void> savePromotionsEnabled(bool enabled) async {
    promotionsEnabled = enabled;
  }

  @override
  Future<void> savePromotions(List<Map<String, dynamic>> promotions) async {
    cachedPromotions = List.from(promotions);
  }

  @override
  List<Map<String, dynamic>> getCachedPromotions() => cachedPromotions;

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) {
    return cachedPromotions
        .where((p) => p['dimension_id'] == dimensionId)
        .toList();
  }

  @override
  Future<void> clearPromotions() async {
    cachedPromotions.clear();
  }

  @override
  List<Map<String, dynamic>> getMyPrograms() => myPrograms;

  @override
  List<Map<String, dynamic>> getFitnessPrograms() => fitnessPrograms;
}

void main() {
  group('PromotionsRepository Tests', () {
    late FakeLocalStorageServiceForPromos fakeStorage;
    late PromotionsRepository repository;

    setUp(() {
      fakeStorage = FakeLocalStorageServiceForPromos();
      repository = PromotionsRepository(fakeStorage);
    });

    test('effectivePromotionsEnabled enforces true if user has no purchased programs', () {
      fakeStorage.isPurchased = false;
      fakeStorage.promotionsEnabled = false;

      expect(repository.effectivePromotionsEnabled, isTrue);

      fakeStorage.isPurchased = true;
      expect(repository.effectivePromotionsEnabled, isFalse);
    });

    test('returns empty list and clears cache when promotions are disabled in settings', () async {
      fakeStorage.promotionsEnabled = false;
      fakeStorage.cachedPromotions = [
        {'id': 1, 'program_id': 101, 'dimension_id': 1, 'title_key': 'Old Promo', 'description_key': 'Old Desc'}
      ];

      final result = await repository.fetchAndCachePromotions();
      expect(result, isEmpty);
      expect(fakeStorage.cachedPromotions, isEmpty);
    });

    test('getCachedPromotions returns parsed ProgramPromotion models', () {
      fakeStorage.cachedPromotions = [
        {
          'id': 1,
          'program_id': 10,
          'dimension_id': 1,
          'title_key': 'Meditation Mastery',
          'description_key': 'Learn to calm your mind',
          'priority': 5,
          'is_active': true,
        },
        {
          'id': 2,
          'program_id': 20,
          'dimension_id': 2,
          'title_key': 'HIIT Burn',
          'description_key': 'Burn calories fast',
          'priority': 3,
          'is_active': true,
        },
      ];

      final promos = repository.getCachedPromotions();
      expect(promos.length, 2);
      expect(promos[0].id, 1);
      expect(promos[0].titleKey, 'Meditation Mastery');
      expect(promos[1].dimensionId, 2);
    });

    test('getCachedPromotionsByDimension filters strictly by dimensionId', () {
      fakeStorage.cachedPromotions = [
        {'id': 1, 'program_id': 10, 'dimension_id': 1, 'title_key': 'Mental 1', 'description_key': 'D1'},
        {'id': 2, 'program_id': 11, 'dimension_id': 1, 'title_key': 'Mental 2', 'description_key': 'D1'},
        {'id': 3, 'program_id': 20, 'dimension_id': 2, 'title_key': 'Fitness 1', 'description_key': 'D2'},
      ];

      final mentalPromos = repository.getCachedPromotionsByDimension(1);
      expect(mentalPromos.length, 2);
      expect(mentalPromos.every((p) => p.dimensionId == 1), isTrue);

      final fitnessPromos = repository.getCachedPromotionsByDimension(2);
      expect(fitnessPromos.length, 1);
      expect(fitnessPromos.first.dimensionId, 2);

      final emptyPromos = repository.getCachedPromotionsByDimension(99);
      expect(emptyPromos, isEmpty);
    });

    test('getRandomPromotionForDimension returns null if disabled or empty', () {
      fakeStorage.promotionsEnabled = false;
      expect(repository.getRandomPromotionForDimension(1), isNull);

      fakeStorage.promotionsEnabled = true;
      expect(repository.getRandomPromotionForDimension(1), isNull);
    });

    test('getRandomPromotionForDimension returns single item or respects random selection', () {
      fakeStorage.cachedPromotions = [
        {'id': 1, 'program_id': 10, 'dimension_id': 1, 'title_key': 'Mental 1', 'description_key': 'D1'},
        {'id': 2, 'program_id': 11, 'dimension_id': 1, 'title_key': 'Mental 2', 'description_key': 'D1'},
      ];

      // With deterministic random seed 0
      final promo0 = repository.getRandomPromotionForDimension(1, randomOverride: Random(0));
      expect(promo0, isNotNull);
      expect([1, 2].contains(promo0!.id), isTrue);

      // Single item case
      fakeStorage.cachedPromotions = [
        {'id': 5, 'program_id': 50, 'dimension_id': 2, 'title_key': 'Fitness Solo', 'description_key': 'Solo'},
      ];
      final soloPromo = repository.getRandomPromotionForDimension(2);
      expect(soloPromo?.id, 5);
    });
  });
}

