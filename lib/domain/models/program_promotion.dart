class ProgramPromotion {
  final int id;
  final int programId;
  final int dimensionId;
  final String titleKey;
  final String descriptionKey;
  final String? imageUrl;
  final int priority;
  final bool isActive;
  final DateTime? startDate;
  final DateTime? endDate;

  const ProgramPromotion({
    required this.id,
    required this.programId,
    required this.dimensionId,
    required this.titleKey,
    required this.descriptionKey,
    this.imageUrl,
    this.priority = 0,
    this.isActive = true,
    this.startDate,
    this.endDate,
  });

  factory ProgramPromotion.fromJson(Map<String, dynamic> json) {
    return ProgramPromotion(
      id: json['id'] as int,
      programId: json['program_id'] as int,
      dimensionId: json['dimension_id'] as int,
      titleKey: json['title_key'] as String? ?? '',
      descriptionKey: json['description_key'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      priority: json['priority'] as int? ?? 0,
      isActive: json['is_active'] as bool? ?? true,
      startDate: json['start_date'] != null
          ? DateTime.tryParse(json['start_date'].toString())
          : null,
      endDate: json['end_date'] != null
          ? DateTime.tryParse(json['end_date'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'program_id': programId,
      'dimension_id': dimensionId,
      'title_key': titleKey,
      'description_key': descriptionKey,
      'image_url': imageUrl,
      'priority': priority,
      'is_active': isActive,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
    };
  }

  ProgramPromotion copyWith({
    int? id,
    int? programId,
    int? dimensionId,
    String? titleKey,
    String? descriptionKey,
    String? imageUrl,
    int? priority,
    bool? isActive,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return ProgramPromotion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      dimensionId: dimensionId ?? this.dimensionId,
      titleKey: titleKey ?? this.titleKey,
      descriptionKey: descriptionKey ?? this.descriptionKey,
      imageUrl: imageUrl ?? this.imageUrl,
      priority: priority ?? this.priority,
      isActive: isActive ?? this.isActive,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProgramPromotion &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          programId == other.programId &&
          dimensionId == other.dimensionId &&
          titleKey == other.titleKey &&
          descriptionKey == other.descriptionKey &&
          imageUrl == other.imageUrl &&
          priority == other.priority &&
          isActive == other.isActive &&
          startDate == other.startDate &&
          endDate == other.endDate;

  @override
  int get hashCode =>
      id.hashCode ^
      programId.hashCode ^
      dimensionId.hashCode ^
      titleKey.hashCode ^
      descriptionKey.hashCode ^
      imageUrl.hashCode ^
      priority.hashCode ^
      isActive.hashCode ^
      startDate.hashCode ^
      endDate.hashCode;
}
