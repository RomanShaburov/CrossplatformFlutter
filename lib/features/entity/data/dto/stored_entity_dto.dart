import 'package:json_annotation/json_annotation.dart';

part 'stored_entity_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class StoredEntityDto {
  const StoredEntityDto({
    required this.id,
    required this.label,
    required this.description,
    required this.aliases,
    required this.claims,
    this.wikipediaTitle,
  });

  final String id;
  final String label;
  final String description;
  final List<String> aliases;
  final Map<String, List<StoredClaimDto>> claims;
  final String? wikipediaTitle;

  factory StoredEntityDto.fromJson(Map<String, dynamic> json) =>
      _$StoredEntityDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredEntityDtoToJson(this);
}

@JsonSerializable()
class StoredClaimDto {
  const StoredClaimDto({
    required this.kind,
    this.text,
    this.amount,
    this.date,
    this.precision,
  });

  final String kind;
  final String? text;
  final int? amount;
  final DateTime? date;
  final String? precision;

  factory StoredClaimDto.fromJson(Map<String, dynamic> json) =>
      _$StoredClaimDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredClaimDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredPageDto {
  const StoredPageDto({
    required this.query,
    required this.offset,
    required this.items,
    required this.labels,
    this.next,
  });

  final String query;
  final int offset;
  final List<StoredEntityDto> items;
  final Map<String, String> labels;
  final int? next;

  factory StoredPageDto.fromJson(Map<String, dynamic> json) =>
      _$StoredPageDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredPageDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDetailDto {
  const StoredDetailDto(this.entity, this.labels);

  final StoredEntityDto entity;
  final Map<String, String> labels;

  factory StoredDetailDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDetailDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredDetailDtoToJson(this);
}
