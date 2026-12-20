import 'package:flutter/foundation.dart';

/// Helper mapping functions and formatters implementing the Flutter Player Contract v5
/// for closed-value lists and execution display rules.
class FitnessContractMappers {
  FitnessContractMappers._();

  /// Maps group_type to human-readable label with fallback to 'Straight Set'.
  static String getGroupTypeLabel(String? groupType) {
    if (groupType == null || groupType.trim().isEmpty) return 'Straight Set';
    switch (groupType.trim().toLowerCase()) {
      case 'straight_set':
        return 'Straight Set';
      case 'superset':
        return 'Superset';
      case 'circuit':
        return 'Circuit';
      case 'giant_set':
        return 'Giant Set';
      default:
        debugPrint('Warning: Unknown group_type "$groupType". Defaulting to "Straight Set".');
        return 'Straight Set';
    }
  }

  /// Maps set_type to badge label with fallback to 'Working'.
  static String getSetTypeBadgeLabel(String? setType) {
    if (setType == null || setType.trim().isEmpty) return 'Working';
    switch (setType.trim().toLowerCase()) {
      case 'warm-up':
      case 'warmup':
        return 'Warm-up';
      case 'working':
        return 'Working';
      case 'top set':
      case 'top_set':
        return 'Top Set';
      case 'amrap':
        return 'AMRAP';
      case 'back-off':
      case 'back_off':
        return 'Back-off';
      case 'drop set':
      case 'drop_set':
        return 'Drop Set';
      case 'interval':
        return 'Interval';
      case 'test':
        return 'Test';
      default:
        debugPrint('Warning: Unknown set_type "$setType". Defaulting to "Working".');
        return 'Working';
    }
  }

  /// Maps intensity_type to display string.
  static String getIntensityTypeDisplay(String? intensityType) {
    if (intensityType == null || intensityType.trim().isEmpty) return '';
    switch (intensityType.trim().toLowerCase()) {
      case '%1rm':
        return '%1RM';
      case '%tm':
        return '%TM';
      case 'rpe':
        return 'RPE';
      case 'rir':
        return 'RIR';
      case 'bodyweight':
        return 'Bodyweight';
      case 'absolute':
        return 'Absolute';
      default:
        debugPrint('Warning: Unknown intensity_type "$intensityType". Showing raw value.');
        return intensityType;
    }
  }

  /// Maps safety_notes.recommended_action (List A.25) to display label.
  static String getRecommendedActionLabel(String? action) {
    if (action == null || action.trim().isEmpty) return '';
    final normalized = action.trim().toLowerCase();
    switch (normalized) {
      case 'substitute exercise':
        return 'Substitute Exercise';
      case 'get coaching':
        return 'Get Coaching';
      case 'stop if symptoms appear':
        return 'Stop If Symptoms Appear';
      case 'consult physician':
        return 'Consult Physician';
      case 'warm up thoroughly':
        return 'Warm Up Thoroughly';
      case 'reduce load':
        return 'Reduce Load';
      case 'avoid exercise':
        return 'Avoid Exercise';
      case 'monitor heart rate':
        return 'Monitor Heart Rate';
      case 'ensure spotter present':
        return 'Ensure Spotter Present';
      default:
        // Capitalize first letters of words as graceful fallback
        return action
            .split(' ')
            .map((w) => w.isNotEmpty ? '${w[0].toUpperCase()}${w.substring(1)}' : '')
            .join(' ');
    }
  }

  /// Formats reps display based on Rule R1.5 (reps / AMRAP)
  static String formatRepsOrAmrap({
    int? repsMin,
    int? repsMax,
    bool isAmrap = false,
    int? amrapRepCap,
  }) {
    if (isAmrap) {
      final base = repsMin != null ? '$repsMin+' : 'AMRAP';
      if (amrapRepCap != null && amrapRepCap > 0) {
        return '$base (cap $amrapRepCap)';
      }
      return base;
    }

    if (repsMin != null && repsMax != null) {
      if (repsMin == repsMax) {
        return '$repsMin';
      }
      return '$repsMin-$repsMax';
    }

    if (repsMin != null) return '$repsMin';
    if (repsMax != null) return '$repsMax';
    return '';
  }

  /// Formats "Set X of Y" based on Rule R0.3
  static String formatSetOrder(int setOrder, int maxSetOrder) {
    return 'Set $setOrder of $maxSetOrder';
  }

  // --- Flutter Work Plan v6 T3 Display Formatting Rules ---

  /// Formats reps text with optional unilateral suffix (e.g. "8", "8-12", "8+", "8 each side")
  static String formatRepsText({
    int? repsMin,
    int? repsMax,
    bool isAmrap = false,
    int? amrapRepCap,
    String? laterality,
    String eachSideLabel = 'each side',
  }) {
    final base = formatRepsOrAmrap(
      repsMin: repsMin,
      repsMax: repsMax,
      isAmrap: isAmrap,
      amrapRepCap: amrapRepCap,
    );
    if (base.isEmpty) return '';
    if (laterality != null && laterality.trim().toLowerCase() == 'unilateral') {
      return '$base $eachSideLabel';
    }
    return base;
  }

  /// Formats set summary string (e.g. "6 sets x 8 reps", "1 set x 10 reps")
  static String formatSetSummary({
    required int setCount,
    required String repsText,
    String setPluralLabel = 'sets',
    String setSingularLabel = 'set',
    String repsLabel = 'reps',
  }) {
    final setWord = setCount == 1 ? setSingularLabel : setPluralLabel;
    if (repsText.isEmpty) {
      return '$setCount $setWord';
    }
    return '$setCount $setWord x $repsText $repsLabel';
  }

  /// Formats time in seconds (e.g. "45 s", "02:30", "45 s per side")
  static String formatTimeText(
    int seconds, {
    String? laterality,
    String perSideLabel = 'per side',
  }) {
    final String timeStr;
    if (seconds < 60) {
      timeStr = '${seconds}s';
    } else {
      final m = (seconds ~/ 60).toString().padLeft(2, '0');
      final s = (seconds % 60).toString().padLeft(2, '0');
      timeStr = '$m:$s';
    }
    if (laterality != null && laterality.trim().toLowerCase() == 'unilateral') {
      return '$timeStr $perSideLabel';
    }
    return timeStr;
  }

  /// Formats distance (e.g. "400 m", "5 km")
  static String formatDistanceText(double? distanceValue, String? distanceUnit) {
    if (distanceValue == null || distanceValue <= 0) return '';
    final unit = distanceUnit != null && distanceUnit.trim().isNotEmpty
        ? distanceUnit.trim()
        : 'm';
    final valStr = distanceValue % 1 == 0
        ? distanceValue.toInt().toString()
        : distanceValue.toStringAsFixed(1);
    return '$valStr $unit';
  }

  /// Rounds a weight value to the nearest plate increment (e.g. 2.5 kg or 5 lb)
  static double roundToPlateIncrement(double value, double increment) {
    if (increment <= 0) return value;
    return (value / increment).round() * increment;
  }

  /// Converts and formats a known load value (e.g. "100 kg")
  static String formatLoadText({
    double? loadValue,
    String? loadUnit,
    String userUnit = 'kg',
    double plateIncrementKg = 2.5,
    String? intensityType,
    String bodyweightLabel = 'Bodyweight',
  }) {
    if (intensityType != null && intensityType.trim().toLowerCase() == 'bodyweight') {
      return bodyweightLabel;
    }
    if (loadValue == null || loadValue <= 0) return '';

    double inTargetUnit = loadValue;
    final sourceUnit = (loadUnit ?? 'kg').trim().toLowerCase();
    final targetUnit = userUnit.trim().toLowerCase();

    if (sourceUnit == 'lb' && targetUnit == 'kg') {
      inTargetUnit = loadValue * 0.45359237;
    } else if (sourceUnit == 'kg' && targetUnit == 'lb') {
      inTargetUnit = loadValue * 2.20462262;
    }

    final rounded = roundToPlateIncrement(inTargetUnit, plateIncrementKg);
    final valStr = rounded % 1 == 0 ? rounded.toInt().toString() : rounded.toStringAsFixed(1);
    return '$valStr $targetUnit';
  }

  /// Computes a load from 1RM or TM and returns formatted string (e.g. "100 kg (75 % 1RM)")
  static String computeAndFormatPercentageLoad({
    required double intensityValue,
    required double maxKg,
    required String intensityType,
    double plateIncrementKg = 2.5,
    String userUnit = 'kg',
  }) {
    if (maxKg <= 0 || intensityValue <= 0) return '';
    final rawComputedKg = maxKg * (intensityValue / 100.0);
    double targetVal = rawComputedKg;
    final targetUnit = userUnit.trim().toLowerCase();
    if (targetUnit == 'lb') {
      targetVal = rawComputedKg * 2.20462262;
    }
    final rounded = roundToPlateIncrement(targetVal, plateIncrementKg);
    final valStr = rounded % 1 == 0 ? rounded.toInt().toString() : rounded.toStringAsFixed(1);
    final percentVal = intensityValue % 1 == 0 ? intensityValue.toInt().toString() : intensityValue.toStringAsFixed(1);
    return '$valStr $targetUnit ($percentVal% ${getIntensityTypeDisplay(intensityType)})';
  }

  /// Calculates estimated 1RM using the canonical Epley formula: weight * (1 + reps / 30)
  static double epleyEstimate1Rm(double weightKg, int reps) {
    if (reps <= 1) return weightKg;
    return weightKg * (1.0 + (reps / 30.0));
  }

  /// Formats RPE / RIR chip label (e.g. "RPE 8 (2 RIR)" or "RIR 2")
  static String formatRpeRirText(String? intensityType, double? intensityValue) {
    if (intensityType == null || intensityValue == null) return '';
    final normalized = intensityType.trim().toLowerCase();
    if (normalized == 'rpe') {
      final rpeVal = intensityValue % 1 == 0 ? intensityValue.toInt().toString() : intensityValue.toStringAsFixed(1);
      final rir = (10.0 - intensityValue).clamp(0.0, 10.0);
      final rirStr = rir % 1 == 0 ? rir.toInt().toString() : rir.toStringAsFixed(1);
      return 'RPE $rpeVal ($rirStr RIR)';
    }
    if (normalized == 'rir') {
      final rirVal = intensityValue % 1 == 0 ? intensityValue.toInt().toString() : intensityValue.toStringAsFixed(1);
      return 'RIR $rirVal';
    }
    return '';
  }

  /// Formats Tempo chip (e.g. "Tempo 3-1-1-0" or "90 rpm")
  static String formatTempoText(String? cadence) {
    if (cadence == null || cadence.trim().isEmpty) return '';
    final trimmed = cadence.trim();
    if (trimmed.toLowerCase().endsWith('rpm')) {
      return trimmed;
    }
    return 'Tempo $trimmed';
  }

  /// Converts a snake_case slug to a clean, human-readable title (e.g. "weight_plates" -> "Weight plates")
  static String cleanSlugLabel(String? slug) {
    if (slug == null || slug.trim().isEmpty) return '';
    final parts = slug.trim().split(RegExp(r'[_\s]+'));
    if (parts.isEmpty) return '';
    final first = parts.first;
    final capFirst = first.isNotEmpty ? '${first[0].toUpperCase()}${first.substring(1).toLowerCase()}' : '';
    final rest = parts.skip(1).map((p) => p.toLowerCase()).join(' ');
    return rest.isNotEmpty ? '$capFirst $rest' : capFirst;
  }
}
