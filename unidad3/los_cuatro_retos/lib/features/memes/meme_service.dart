import 'package:flutter/material.dart';

class MemeFilter {
  const MemeFilter({
    required this.label,
    required this.icon,
    this.apiValue,
  });

  final String label;
  final IconData icon;
  final String? apiValue;
}

const memeFilters = <MemeFilter>[
  MemeFilter(label: 'Original', icon: Icons.image_outlined),
  MemeFilter(label: 'Mono', icon: Icons.filter_b_and_w_rounded, apiValue: 'mono'),
  MemeFilter(label: 'Sepia', icon: Icons.filter_vintage_rounded, apiValue: 'sepia'),
  MemeFilter(label: 'Blur', icon: Icons.blur_on_rounded, apiValue: 'blur'),
  MemeFilter(label: 'Pixel', icon: Icons.grid_on_rounded, apiValue: 'pixel'),
];

/// Construye la URL dinámica de Cataas.
///
/// El texto va en la ruta y el tamaño, color, filtro y cache-buster en los
/// query parameters. El `_` evita que Flutter reutilice una imagen cacheada
/// cuando se pide otro gato con la misma frase.
String buildCataasUrl({
  required String text,
  String? filter,
  int? cacheBuster,
}) {
  final phrase = text.trim().isEmpty ? 'Los cuatro retos' : text.trim();
  final query = <String, String>{
    'fontSize': '44',
    'fontColor': 'white',
    'width': '900',
    'height': '900',
    if (filter != null && filter.isNotEmpty) 'filter': filter,
    '_': '${cacheBuster ?? DateTime.now().millisecondsSinceEpoch}',
  };
  return 'https://cataas.com/cat/says/${Uri.encodeComponent(phrase)}?'
      '${Uri(queryParameters: query).query}';
}
