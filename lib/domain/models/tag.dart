import 'package:freezed_annotation/freezed_annotation.dart';

part 'tag.freezed.dart';
part 'tag.g.dart';

@freezed
abstract class Tag with _$Tag {
  const factory Tag({
    required int id,
    required String type, // e.g., "BodyPart", "Location", "Equipment", "WorkoutType"
    required String name, // e.g., "Chest", "Home", "Dumbbells", "HIIT"
    String? iconUrl,
  }) = _Tag;

  factory Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);
}
