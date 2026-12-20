import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum CatalogStatus {
  @JsonValue('draft')
  draft,
  @JsonValue('available')
  available,
  @JsonValue('archived')
  archived,
  @JsonValue('retired')
  retired,
}
