import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_improv_path.freezed.dart';
part 'user_improv_path.g.dart';

@freezed
abstract class UserImprovPath with _$UserImprovPath {
  const factory UserImprovPath({
    required int id,
    @JsonKey(name: 'improv_path_id') required int improvPathId,
    @JsonKey(name: 'acquisition_type') @Default('free_download') String acquisitionType,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'final_date') DateTime? finalDate,
  }) = _UserImprovPath;

  factory UserImprovPath.fromJson(Map<String, dynamic> json) => _$UserImprovPathFromJson(json);
}
