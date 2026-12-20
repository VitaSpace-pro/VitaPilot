import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/localized_media_attachment.dart';

part 'habit.freezed.dart';
part 'habit.g.dart';

@freezed
abstract class Habit with _$Habit {
  const factory Habit({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @JsonKey(name: 'localized_media') LocalizedMediaAttachment? media,
    DateTime? recommendedDate,
  }) = _Habit;

  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);
}
