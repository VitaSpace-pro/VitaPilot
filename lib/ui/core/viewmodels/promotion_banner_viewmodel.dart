import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/program_promotion.dart';

class PromotionBannerViewModel extends ChangeNotifier {
  final PromotionsRepository _promotionsRepository;

  ProgramPromotion? _currentPromotion;
  bool _isDismissedForSession = false;
  int? _activeDimensionId;

  PromotionBannerViewModel(
    this._promotionsRepository, [
    LocalStorageService? _,
  ]) {
    _promotionsRepository.addListener(_onRepositoryUpdated);
  }

  ProgramPromotion? get currentPromotion => _currentPromotion;
  bool get isDismissedForSession => _isDismissedForSession;
  bool get isVisible =>
      _currentPromotion != null &&
      !_isDismissedForSession &&
      _promotionsRepository.effectivePromotionsEnabled;

  void _onRepositoryUpdated() {
    if (_activeDimensionId != null) {
      loadPromotionForDimension(_activeDimensionId!);
    }
  }

  /// Loads 1 random program from the cached programs for the specified dimension
  void loadPromotionForDimension(int dimensionId, {Random? randomOverride}) {
    _activeDimensionId = dimensionId;

    if (!_promotionsRepository.effectivePromotionsEnabled) {
      _currentPromotion = null;
      notifyListeners();
      return;
    }

    _currentPromotion = _promotionsRepository.getRandomPromotionForDimension(
      dimensionId,
      randomOverride: randomOverride,
    );
    notifyListeners();
  }

  /// Dismisses the banner for the current session
  void dismiss() {
    _isDismissedForSession = true;
    notifyListeners();
  }

  /// Resets session dismissal (e.g., for testing or new session)
  void resetDismissal() {
    _isDismissedForSession = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _promotionsRepository.removeListener(_onRepositoryUpdated);
    super.dispose();
  }
}

