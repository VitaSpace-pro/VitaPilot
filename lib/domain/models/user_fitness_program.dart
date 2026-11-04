import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_fitness_program.freezed.dart';
part 'user_fitness_program.g.dart';

@freezed
abstract class UserFitnessProgram with _$UserFitnessProgram {
  const factory UserFitnessProgram({
    required int id,
    @JsonKey(name: 'fitness_program_id') required int fitnessProgramId,
    @JsonKey(name: 'acquisition_type') @Default('free_download') String acquisitionType,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'final_date') DateTime? finalDate,
  }) = _UserFitnessProgram;

  factory UserFitnessProgram.fromJson(Map<String, dynamic> json) => _$UserFitnessProgramFromJson(json);
}
