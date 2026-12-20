import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/media_attachment.dart';

part 'localized_media_attachment.freezed.dart';
part 'localized_media_attachment.g.dart';

@freezed
abstract class LocalizedMediaAttachment with _$LocalizedMediaAttachment {
  const LocalizedMediaAttachment._();

  const factory LocalizedMediaAttachment({
    required MediaType type,
    // A map where the key is the language code (e.g. 'en', 'es') and the value is the media URL
    required Map<String, String> urls,
    // A map where the key is the language code and the value is the thumbnail URL
    Map<String, String>? thumbnailUrls,
  }) = _LocalizedMediaAttachment;

  factory LocalizedMediaAttachment.fromJson(Map<String, dynamic> json) => 
      _$LocalizedMediaAttachmentFromJson(json);

  /// Helper method to safely get a URL based on the user's language code
  String getUrlFor(String languageCode, {String fallback = 'en'}) {
    if (urls.isEmpty) return '';
    return urls[languageCode] ?? urls[fallback] ?? urls.values.first;
  }

  /// Helper method to safely get a thumbnail URL based on the user's language code
  String? getThumbnailUrlFor(String languageCode, {String fallback = 'en'}) {
    if (thumbnailUrls == null || thumbnailUrls!.isEmpty) return null;
    return thumbnailUrls![languageCode] ?? thumbnailUrls![fallback] ?? thumbnailUrls!.values.first;
  }
}
