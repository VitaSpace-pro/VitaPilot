import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_improv_program.freezed.dart';
part 'user_improv_program.g.dart';

@freezed
abstract class UserImprovProgram with _$UserImprovProgram {
  const factory UserImprovProgram({
    required int id,
    @JsonKey(name: 'improv_program_id') required int improvProgramId,
    @JsonKey(name: 'acquisition_type') @Default('free_download') String acquisitionType,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'final_date') DateTime? finalDate,
  }) = _UserImprovProgram;

  factory UserImprovProgram.fromJson(Map<String, dynamic> json) => _$UserImprovProgramFromJson(json);
}
