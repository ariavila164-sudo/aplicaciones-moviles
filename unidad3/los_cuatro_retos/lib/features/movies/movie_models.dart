import 'package:flutter/material.dart';

enum MovieSource { tmdb, itunes }

extension MovieSourceLabel on MovieSource {
  String get label => switch (this) {
    MovieSource.tmdb => 'TMDB',
    MovieSource.itunes => 'iTunes',
  };
}

class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.year,
    required this.genre,
    required this.source,
    this.posterUrl,
    this.backdropUrl,
    this.rating,
    this.watchPageUrl,
    this.trailerUrl,
  });

  final int id;
  final String title;
  final String overview;
  final String year;
  final String genre;
  final MovieSource source;
  final String? posterUrl;
  final String? backdropUrl;
  final double? rating;

  /// Ficha oficial de la película (Apple TV o TMDB) para ver dónde comprarla
  /// o rentarla legalmente.
  final String? watchPageUrl;

  /// Tráiler oficial cuando la fuente lo incluye.
  final String? trailerUrl;
}

/// Tipo de disponibilidad que reporta la guía de plataformas.
enum WatchOfferKind {
  subscription('Incluida en suscripción', Icons.subscriptions_rounded),
  free('Gratis', Icons.play_circle_outline_rounded),
  ads('Gratis con anuncios', Icons.campaign_outlined),
  rent('Renta', Icons.shopping_bag_outlined),
  buy('Compra', Icons.sell_outlined);

  const WatchOfferKind(this.label, this.icon);

  final String label;
  final IconData icon;
}

class WatchProvider {
  const WatchProvider({required this.name, this.logoUrl});

  final String name;
  final String? logoUrl;
}

class WatchProviderGroup {
  const WatchProviderGroup({required this.kind, required this.providers});

  final WatchOfferKind kind;
  final List<WatchProvider> providers;
}

/// Opciones legales para ver una película. La app abre la ficha del proveedor
/// o el tráiler en el navegador; nunca reproduce la película completa.
class MovieWatchOptions {
  const MovieWatchOptions({
    required this.movieTitle,
    this.trailerUrl,
    this.watchPageUrl,
    this.notice,
    this.groups = const [],
  });

  final String movieTitle;
  final String? trailerUrl;
  final String? watchPageUrl;
  final String? notice;
  final List<WatchProviderGroup> groups;

  bool get hasLinks =>
      (trailerUrl ?? '').isNotEmpty || (watchPageUrl ?? '').isNotEmpty;

  bool get isEmpty => !hasLinks && groups.isEmpty;
}

class MovieFeed {
  const MovieFeed({required this.movies, required this.source, this.notice});

  final List<Movie> movies;
  final MovieSource source;
  final String? notice;
}

class MovieMood {
  const MovieMood({
    required this.id,
    required this.label,
    required this.tagline,
    required this.icon,
    required this.color,
    required this.itunesTerm,
    this.tmdbGenreId,
  });

  final String id;
  final String label;
  final String tagline;
  final IconData icon;
  final Color color;
  final String itunesTerm;
  final int? tmdbGenreId;
}

/// Los estados de ánimo se traducen a géneros de TMDB y términos de iTunes.
const movieMoods = <MovieMood>[
  MovieMood(
    id: 'surprise',
    label: 'Sorpréndeme',
    tagline: 'Una sorpresa para hoy',
    icon: Icons.auto_awesome_rounded,
    color: Color(0xFFB79BFF),
    itunesTerm: 'cine',
  ),
  MovieMood(
    id: 'comedy',
    label: 'Reír',
    tagline: 'Comedia para desconectar',
    icon: Icons.sentiment_very_satisfied_rounded,
    color: Color(0xFFFFC65C),
    itunesTerm: 'comedia',
    tmdbGenreId: 35,
  ),
  MovieMood(
    id: 'action',
    label: 'Acción',
    tagline: 'Adrenalina sin pausa',
    icon: Icons.local_fire_department_rounded,
    color: Color(0xFFFF7A6B),
    itunesTerm: 'action',
    tmdbGenreId: 28,
  ),
  MovieMood(
    id: 'romance',
    label: 'Amor',
    tagline: 'Historias que enamoran',
    icon: Icons.favorite_rounded,
    color: Color(0xFFFF6FAE),
    itunesTerm: 'romance',
    tmdbGenreId: 10749,
  ),
  MovieMood(
    id: 'horror',
    label: 'Miedo',
    tagline: 'Para dormir con la luz prendida',
    icon: Icons.dark_mode_rounded,
    color: Color(0xFF8A7CFF),
    itunesTerm: 'terror',
    tmdbGenreId: 27,
  ),
  MovieMood(
    id: 'scifi',
    label: 'Sci-fi',
    tagline: 'Otros mundos, otros futuros',
    icon: Icons.rocket_launch_rounded,
    color: Color(0xFF4ADBFF),
    itunesTerm: 'ciencia ficcion',
    tmdbGenreId: 878,
  ),
  MovieMood(
    id: 'animation',
    label: 'Animación',
    tagline: 'Magia para todas las edades',
    icon: Icons.animation_rounded,
    color: Color(0xFF5BE7B8),
    itunesTerm: 'animacion',
    tmdbGenreId: 16,
  ),
];
