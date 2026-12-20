import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/catalog_status.dart';

part 'catalog_tracking_module.freezed.dart';
part 'catalog_tracking_module.g.dart';

@freezed
abstract class CatalogTrackingModule with _$CatalogTrackingModule {
  const CatalogTrackingModule._();

  const factory CatalogTrackingModule({
    required int id,
    @JsonKey(name: 'module_type') required String moduleType,
    @JsonKey(name: 'catalog_status') required CatalogStatus catalogStatus,
    required double price,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    @JsonKey(name: 'translated_name') required String translatedName,
    @JsonKey(name: 'translated_description') required String translatedDescription,
  }) = _CatalogTrackingModule;

  factory CatalogTrackingModule.fromJson(Map<String, dynamic> json) => _$CatalogTrackingModuleFromJson(json);

  bool get isFree => price == 0.0;
}
