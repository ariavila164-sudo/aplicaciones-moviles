import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import 'movie_models.dart';

/// Permite configurar la API key en tiempo de ejecución desde la UI.
abstract final class TmdbConfig {
  static const String _compiledKey = String.fromEnvironment('TMDB_API_KEY');

  static String? apiKey = _compiledKey.trim().isEmpty
      ? null
      : _compiledKey.trim();

  static bool get hasApiKey => (apiKey ?? '').trim().isNotEmpty;
}

class MovieApiException implements Exception {
  const MovieApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class MovieService {
  MovieService({
    http.Client? client,
    String? apiKey,
    Random? random,
    this.timeout = const Duration(seconds: 18),
  }) : _client = client ?? http.Client(),
       _apiKeyOverride = apiKey,
       _random = random ?? Random();

  final http.Client _client;
  final String? _apiKeyOverride;
  final Random _random;
  final Duration timeout;

  static const _tmdbBase = 'https://api.themoviedb.org/3';
  static const _tmdbImages = 'https://image.tmdb.org/t/p';

  String? get _apiKey {
    final override = _apiKeyOverride;
    if (override != null) {
      return override.trim().isEmpty ? null : override.trim();
    }
    return TmdbConfig.apiKey;
  }

  bool get usesTmdb => _apiKey != null;

  Future<MovieFeed> fetchMovies(MovieMood mood) async {
    final key = _apiKey;
    if (key != null) {
      try {
        return await _fetchTmdb(mood, key);
      } catch (_) {
        // Si TMDB falla (clave inválida, sin red o límite), iTunes mantiene
        // la app usable y le muestra al usuario una alternativa.
        try {
          final fallback = await _fetchItunes(mood);
          return MovieFeed(
            movies: fallback.movies,
            source: MovieSource.itunes,
            notice: 'TMDB no respondió. Mostrando una cartelera de iTunes mientras tanto.',
          );
        } catch (error) {
          throw MovieApiException(
            'No pudimos cargar películas. Revisa tu conexión e inténtalo de nuevo.',
          );
        }
      }
    }

    return _fetchItunes(mood);
  }

  Future<MovieFeed> _fetchTmdb(MovieMood mood, String key) async {
    final endpoint = mood.tmdbGenreId == null
        ? '$_tmdbBase/trending/movie/week'
        : '$_tmdbBase/discover/movie';
    final uri = Uri.parse(endpoint).replace(
      queryParameters: {
        'api_key': key,
        'language': 'es-MX',
        'include_adult': 'false',
        if (mood.tmdbGenreId != null) 'with_genres': '${mood.tmdbGenreId}',
        if (mood.tmdbGenreId != null) 'sort_by': 'popularity.desc',
        if (mood.tmdbGenreId != null) 'vote_count.gte': '80',
      },
    );

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw MovieApiException('TMDB respondió ${response.statusCode}.');
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const MovieApiException('TMDB devolvió una respuesta inesperada.');
    }

    final results = body['results'];
    if (results is! List || results.isEmpty) {
      throw const MovieApiException('TMDB no devolvió películas.');
    }

    final movies = <Movie>[];
    final seen = <String>{};
    for (final raw in results.whereType<Map<String, dynamic>>()) {
      final title = (raw['title'] ?? raw['original_title'] ?? '')
          .toString()
          .trim();
      if (title.isEmpty || !seen.add(title.toLowerCase())) continue;

      final posterPath = raw['poster_path'] as String?;
      final backdropPath = raw['backdrop_path'] as String?;
      final releaseDate = (raw['release_date'] ?? '').toString();
      final id = (raw['id'] as num?)?.toInt() ?? movies.length;
      movies.add(
        Movie(
          id: id,
          title: title,
          overview: _cleanText(
            (raw['overview'] ?? '').toString(),
            fallback: 'Sin sinopsis disponible por ahora.',
          ),
          year: releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '—',
          genre: mood.id == 'surprise' ? 'Tendencias' : mood.label,
          source: MovieSource.tmdb,
          posterUrl: posterPath == null ? null : '$_tmdbImages/w500$posterPath',
          backdropUrl: backdropPath == null
              ? null
              : '$_tmdbImages/w780$backdropPath',
          rating: (raw['vote_average'] as num?)?.toDouble(),
          watchPageUrl: 'https://www.themoviedb.org/movie/$id',
        ),
      );
    }

    if (movies.isEmpty) {
      throw const MovieApiException('TMDB no devolvió películas.');
    }
    return MovieFeed(movies: movies, source: MovieSource.tmdb);
  }

  Future<MovieFeed> _fetchItunes(MovieMood mood) async {
    final surpriseTerms = ['amor', 'accion', 'comedia', 'aventura', 'suspenso'];
    final term = mood.id == 'surprise'
        ? surpriseTerms[_random.nextInt(surpriseTerms.length)]
        : mood.itunesTerm;

    final uri = Uri.https('itunes.apple.com', '/search', {
      'term': term,
      'country': 'MX',
      'lang': 'es_mx',
      'attribute': 'featureFilmTerm',
      'limit': '100',
    });

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw MovieApiException('iTunes respondió ${response.statusCode}.');
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const MovieApiException(
        'iTunes devolvió una respuesta inesperada.',
      );
    }

    final results = body['results'];
    if (results is! List) {
      throw const MovieApiException('iTunes no devolvió resultados.');
    }

    final movies = <Movie>[];
    final seen = <String>{};
    for (final raw in results.whereType<Map<String, dynamic>>()) {
      if (raw['kind'] != 'feature-movie') continue;
      final title = (raw['trackName'] ?? '').toString().trim();
      if (title.isEmpty || !seen.add(title.toLowerCase())) continue;
      final artwork = (raw['artworkUrl100'] ?? '').toString();
      final releaseDate = (raw['releaseDate'] ?? '').toString();
      movies.add(
        Movie(
          id: (raw['trackId'] as num?)?.toInt() ?? movies.length,
          title: title,
          overview: _cleanText(
            (raw['longDescription'] ?? raw['shortDescription'] ?? '')
                .toString(),
            fallback: 'Sin sinopsis disponible por ahora.',
          ),
          year: releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '—',
          genre: (raw['primaryGenreName'] ?? mood.label).toString(),
          source: MovieSource.itunes,
          posterUrl: artwork.isEmpty
              ? null
              : artwork.replaceFirst('100x100bb', '600x600bb'),
          rating: null,
          watchPageUrl: _httpUrl(raw['trackViewUrl']),
          trailerUrl: _httpUrl(raw['previewUrl']),
        ),
      );
    }

    if (movies.isEmpty) {
      throw const MovieApiException('iTunes no devolvió películas.');
    }
    return MovieFeed(movies: movies, source: MovieSource.itunes);
  }

  /// Busca el tráiler y las plataformas legales donde ver [movie].
  ///
  /// iTunes ya incluye los enlaces en el catálogo. TMDB necesita una consulta
  /// extra con `videos` y `watch/providers` (datos de JustWatch). La app solo
  /// abre páginas externas: nunca reproduce la película completa.
  Future<MovieWatchOptions> fetchWatchOptions(
    Movie movie, {
    String region = 'MX',
  }) async {
    if (movie.source == MovieSource.itunes) {
      return MovieWatchOptions(
        movieTitle: movie.title,
        trailerUrl: _httpUrl(movie.trailerUrl),
        watchPageUrl: _httpUrl(movie.watchPageUrl),
        notice:
            'Apple TV muestra la ficha oficial con opciones de compra o '
            'renta. El tráiler se abre en tu reproductor o navegador.',
      );
    }

    final key = _apiKey;
    if (key == null) {
      throw const MovieApiException(
        'Conecta tu API key de TMDB para consultar tráileres y plataformas.',
      );
    }

    final safeRegion = region.trim().isEmpty
        ? 'MX'
        : region.trim().toUpperCase();
    final uri = Uri.parse('$_tmdbBase/movie/${movie.id}').replace(
      queryParameters: {
        'api_key': key,
        'language': 'es-MX',
        'append_to_response': 'videos,watch/providers',
      },
    );

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw MovieApiException(
        'TMDB respondió ${response.statusCode} al buscar dónde verla.',
      );
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const MovieApiException(
        'TMDB devolvió una respuesta inesperada al buscar dónde verla.',
      );
    }

    return _parseTmdbWatchOptions(body: body, movie: movie, region: safeRegion);
  }

  MovieWatchOptions _parseTmdbWatchOptions({
    required Map<String, dynamic> body,
    required Movie movie,
    required String region,
  }) {
    final trailerUrl = _pickYouTubeTrailer(body['videos']);
    final providerData = _regionWatchProviders(body['watch/providers'], region);

    final groups = <WatchProviderGroup>[];
    for (final kind in WatchOfferKind.values) {
      final providers = _parseProviders(providerData?[_providerKey(kind)]);
      if (providers.isNotEmpty) {
        groups.add(WatchProviderGroup(kind: kind, providers: providers));
      }
    }

    final fallbackWatchPage =
        'https://www.themoviedb.org/movie/${movie.id}/watch?locale=$region';
    final watchPageUrl =
        _httpUrl(providerData?['link']) ??
        _httpUrl(movie.watchPageUrl) ??
        fallbackWatchPage;

    String? notice;
    if (groups.isEmpty) {
      notice =
          'TMDB no reporta plataformas disponibles en $region. La ficha de '
          'TMDB puede tener más opciones para tu país.';
    }

    return MovieWatchOptions(
      movieTitle: movie.title,
      trailerUrl: trailerUrl,
      watchPageUrl: watchPageUrl,
      notice: notice,
      groups: groups,
    );
  }

  String _providerKey(WatchOfferKind kind) => switch (kind) {
    WatchOfferKind.subscription => 'flatrate',
    WatchOfferKind.free => 'free',
    WatchOfferKind.ads => 'ads',
    WatchOfferKind.rent => 'rent',
    WatchOfferKind.buy => 'buy',
  };

  Map? _regionWatchProviders(dynamic raw, String region) {
    if (raw is! Map) return null;
    final results = raw['results'];
    if (results is! Map) return null;
    final data = results[region] ?? results[region.toLowerCase()];
    return data is Map ? data : null;
  }

  List<WatchProvider> _parseProviders(dynamic raw) {
    if (raw is! List) return const [];

    final providers = <WatchProvider>[];
    final seen = <String>{};
    for (final item in raw) {
      if (item is! Map) continue;
      final name = (item['provider_name'] ?? '').toString().trim();
      if (name.isEmpty || !seen.add(name.toLowerCase())) continue;
      final logoPath = (item['logo_path'] ?? '').toString().trim();
      providers.add(
        WatchProvider(
          name: name,
          logoUrl: logoPath.isEmpty ? null : '$_tmdbImages/w92$logoPath',
        ),
      );
    }
    return providers;
  }

  String? _pickYouTubeTrailer(dynamic raw) {
    if (raw is! Map) return null;
    final results = raw['results'];
    if (results is! List) return null;

    final candidates = <(int, String)>[];
    for (final item in results) {
      if (item is! Map) continue;
      if ((item['site'] ?? '').toString().toLowerCase() != 'youtube') continue;

      final key = (item['key'] ?? '').toString().trim();
      if (key.isEmpty) continue;

      final type = (item['type'] ?? '').toString().toLowerCase();
      var score = switch (type) {
        'trailer' => 10,
        'teaser' => 4,
        _ => 0,
      };
      if (score == 0) continue;
      if (item['official'] == true) score += 5;
      if ((item['iso_639_1'] ?? '').toString().toLowerCase() == 'es') {
        score += 3;
      }
      candidates.add((score, key));
    }

    if (candidates.isEmpty) return null;
    candidates.sort((a, b) => b.$1.compareTo(a.$1));
    return 'https://www.youtube.com/watch?v=${candidates.first.$2}';
  }

  String? _httpUrl(dynamic raw) {
    final value = raw?.toString().trim() ?? '';
    if (value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    if (uri == null) return null;
    if (uri.scheme != 'https' && uri.scheme != 'http') return null;
    return value;
  }

  String _cleanText(String raw, {required String fallback}) {
    final clean = raw
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return clean.isEmpty ? fallback : clean;
  }
}
