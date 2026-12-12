import '../../domain/entity_model.dart';
import '../dto/stored_entity_dto.dart';

extension StoredEntityMapper on StoredEntityDto {
  EntityModel toModel() => EntityModel(
    id: id,
    label: label,
    description: description,
    aliases: aliases,
    wikipediaTitle: wikipediaTitle,
    claims: claims.map(
      (property, values) => MapEntry(
        property,
        values.map((value) => value.toModel()).nonNulls.toList(),
      ),
    ),
  );
}

extension EntityStorageMapper on EntityModel {
  StoredEntityDto toStored() => StoredEntityDto(
    id: id,
    label: label,
    description: description,
    aliases: aliases,
    wikipediaTitle: wikipediaTitle,
    claims: claims.map(
      (property, values) =>
          MapEntry(property, values.map((value) => value.toStored()).toList()),
    ),
  );
}

extension on StoredClaimDto {
  ClaimValue? toModel() => switch ((kind, text, amount, date, precision)) {
    ('entity', final String id, _, _, _) => EntityRef(id),
    ('text', final String text, _, _, _) => TextValue(text),
    ('quantity', _, final int amount, _, _) => QuantityValue(amount),
    ('date', _, _, final DateTime date, 'day') => DateValue(
      date,
      DatePrecision.day,
    ),
    ('date', _, _, final DateTime date, 'month') => DateValue(
      date,
      DatePrecision.month,
    ),
    ('date', _, _, final DateTime date, 'year') => DateValue(
      date,
      DatePrecision.year,
    ),
    _ => null,
  };
}

extension on ClaimValue {
  StoredClaimDto toStored() => switch (this) {
    EntityRef(:final id) => StoredClaimDto(kind: 'entity', text: id),
    TextValue(:final text) => StoredClaimDto(kind: 'text', text: text),
    QuantityValue(:final amount) => StoredClaimDto(
      kind: 'quantity',
      amount: amount,
    ),
    DateValue(:final date, :final precision) => StoredClaimDto(
      kind: 'date',
      date: date,
      precision: precision.name,
    ),
  };
}
