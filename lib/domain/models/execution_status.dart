import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum ExecutionStatus {
  @JsonValue('not_started')
  notStarted,
  @JsonValue('active')
  active,
  @JsonValue('paused')
  paused,
  @JsonValue('finished')
  finished,
}
