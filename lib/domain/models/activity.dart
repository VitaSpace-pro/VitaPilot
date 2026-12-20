import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/localized_media_attachment.dart';

part 'activity.freezed.dart';
part 'activity.g.dart';

@freezed
abstract class Activity with _$Activity {
  const factory Activity({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @JsonKey(name: 'localized_media') LocalizedMediaAttachment? media,
    DateTime? recommendedDate,
  }) = _Activity;

  factory Activity.fromJson(Map<String, dynamic> json) => _$ActivityFromJson(json);
}
