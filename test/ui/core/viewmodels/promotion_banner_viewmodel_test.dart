import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';

class MockLocalStorageService extends LocalStorageService {
  bool enabled = true;
  bool isPurchased = true;
  List<Map<String, dynamic>> promos = [];

  @override
  bool getPromotionsEnabled() => enabled;

  @override
  bool hasPurchasedPrograms() => isPurchased;

  @override
  List<Map<String, dynamic>> getCachedPromotions() => promos;

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) {
    return promos.where((p) => p['dimension_id'] == dimensionId).toList();
  }

  @override
  Future<void> clearPromotions() async {
    promos.clear();
  }
}

void main() {
  group('PromotionBannerViewModel Tests', () {
    late MockLocalStorageService fakeStorage;
    late PromotionsRepository repository;
    late PromotionBannerViewModel viewModel;

    setUp(() {
      fakeStorage = MockLocalStorageService();
      repository = PromotionsRepository(fakeStorage);
      viewModel = PromotionBannerViewModel(repository, fakeStorage);
    });

    test('initial state is not visible and null promotion', () {
      expect(viewModel.currentPromotion, isNull);
      expect(viewModel.isVisible, isFalse);
      expect(viewModel.isDismissedForSession, isFalse);
    });

    test('loadPromotionForDimension sets currentPromotion and isVisible', () {
      fakeStorage.promos = [
        {
          'id': 1,
          'program_id': 100,
          'dimension_id': 1,
          'title_key': 'Serenidad Diaria',
          'description_key': 'Aprende a meditar',
          'priority': 1,
          'is_active': true,
        }
      ];

      viewModel.loadPromotionForDimension(1);

      expect(viewModel.currentPromotion, isNotNull);
      expect(viewModel.currentPromotion!.id, 1);
      expect(viewModel.isVisible, isTrue);
    });

    test('when promotions are disabled in settings, isVisible remains false for paying users', () {
      fakeStorage.isPurchased = true;
      fakeStorage.enabled = false;
      fakeStorage.promos = [
        {
          'id': 1,
          'program_id': 100,
          'dimension_id': 1,
          'title_key': 'Test Promo',
          'description_key': 'Desc',
        }
      ];

      viewModel.loadPromotionForDimension(1);

      expect(viewModel.currentPromotion, isNull);
      expect(viewModel.isVisible, isFalse);
    });

    test('when user is free (no purchased programs), promotion banner remains visible even if disabled in storage', () {
      fakeStorage.isPurchased = false; // Free user
      fakeStorage.enabled = false;
      fakeStorage.promos = [
        {
          'id': 1,
          'program_id': 100,
          'dimension_id': 1,
          'title_key': 'Test Promo',
          'description_key': 'Desc',
        }
      ];

      viewModel.loadPromotionForDimension(1);

      expect(viewModel.currentPromotion, isNotNull);
      expect(viewModel.isVisible, isTrue);
    });

    test('dismiss hides the banner for the active session', () {
      fakeStorage.promos = [
        {
          'id': 2,
          'program_id': 200,
          'dimension_id': 2,
          'title_key': 'Fuerza Total',
          'description_key': 'Entrenamiento guiado',
        }
      ];

      viewModel.loadPromotionForDimension(2);
      expect(viewModel.isVisible, isTrue);

      viewModel.dismiss();
      expect(viewModel.isDismissedForSession, isTrue);
      expect(viewModel.isVisible, isFalse);

      viewModel.resetDismissal();
      expect(viewModel.isDismissedForSession, isFalse);
      expect(viewModel.isVisible, isTrue);
    });
  });
}

