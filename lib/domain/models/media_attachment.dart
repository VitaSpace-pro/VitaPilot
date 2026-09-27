import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_attachment.freezed.dart';
part 'media_attachment.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum MediaType {
  video,
  audio,
  image,
}

@freezed
abstract class MediaAttachment with _$MediaAttachment {
  const factory MediaAttachment({
    required MediaType type,
    required String url,
    String? thumbnailUrl,
  }) = _MediaAttachment;

  factory MediaAttachment.fromJson(Map<String, dynamic> json) => _$MediaAttachmentFromJson(json);
}
