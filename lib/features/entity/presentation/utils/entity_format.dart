import 'package:flutter/material.dart';
import 'package:wikidata_catalog/features/entity/domain/entity_model.dart';

extension EntityFormat on EntityModel {
  IconData get placeholderIcon => switch (typeId) {
    'Q5' => Icons.person,
    'Q3624078' => Icons.flag,
    'Q5119' || 'Q515' => Icons.location_city,
    'Q3305213' => Icons.palette,
    'Q33506' => Icons.museum,
    'Q12518' => Icons.cell_tower,
    'Q634' => Icons.public,
    _ => Icons.category,
  };
}
