// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_entity_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredEntityDto _$StoredEntityDtoFromJson(Map<String, dynamic> json) =>
    StoredEntityDto(
      id: json['id'] as String,
      label: json['label'] as String,
      description: json['description'] as String,
      aliases: (json['aliases'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      claims: (json['claims'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => StoredClaimDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ),
      wikipediaTitle: json['wikipediaTitle'] as String?,
    );

Map<String, dynamic> _$StoredEntityDtoToJson(StoredEntityDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'description': instance.description,
      'aliases': instance.aliases,
      'claims': instance.claims.map(
        (k, e) => MapEntry(k, e.map((e) => e.toJson()).toList()),
      ),
      'wikipediaTitle': instance.wikipediaTitle,
    };

StoredClaimDto _$StoredClaimDtoFromJson(Map<String, dynamic> json) =>
    StoredClaimDto(
      kind: json['kind'] as String,
      text: json['text'] as String?,
      amount: (json['amount'] as num?)?.toInt(),
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
      precision: json['precision'] as String?,
    );

Map<String, dynamic> _$StoredClaimDtoToJson(StoredClaimDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'text': instance.text,
      'amount': instance.amount,
      'date': instance.date?.toIso8601String(),
      'precision': instance.precision,
    };

StoredPageDto _$StoredPageDtoFromJson(Map<String, dynamic> json) =>
    StoredPageDto(
      query: json['query'] as String,
      offset: (json['offset'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => StoredEntityDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      labels: Map<String, String>.from(json['labels'] as Map),
      next: (json['next'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StoredPageDtoToJson(StoredPageDto instance) =>
    <String, dynamic>{
      'query': instance.query,
      'offset': instance.offset,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'labels': instance.labels,
      'next': instance.next,
    };

StoredDetailDto _$StoredDetailDtoFromJson(Map<String, dynamic> json) =>
    StoredDetailDto(
      StoredEntityDto.fromJson(json['entity'] as Map<String, dynamic>),
      Map<String, String>.from(json['labels'] as Map),
    );

Map<String, dynamic> _$StoredDetailDtoToJson(StoredDetailDto instance) =>
    <String, dynamic>{
      'entity': instance.entity.toJson(),
      'labels': instance.labels,
    };
