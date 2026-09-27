import 'package:freezed_annotation/freezed_annotation.dart';

part 'dimension.freezed.dart';
part 'dimension.g.dart';

@freezed
abstract class Dimension with _$Dimension {
  const factory Dimension({
    required int id,
    required String name,
    required String description,
  }) = _Dimension;

  factory Dimension.fromJson(Map<String, dynamic> json) => _$DimensionFromJson(json);
}
