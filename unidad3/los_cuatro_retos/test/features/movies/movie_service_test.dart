import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:los_cuatro_retos/features/movies/movie_models.dart';
import 'package:los_cuatro_retos/features/movies/movie_service.dart';

const _jsonHeaders = {'content-type': 'application/json; charset=utf-8'};

void main() {
  final action = movieMoods.firstWhere((mood) => mood.id == 'action');

  test('iTunes se usa cuando no hay clave de TMDB', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'itunes.apple.com');
      expect(request.url.queryParameters['term'], 'action');
      expect(request.url.queryParameters['country'], 'MX');
      return http.Response(
        jsonEncode({
          'resultCount': 3,
          'results': [
            {
              'kind': 'feature-movie',
              'trackId': 1,
              'trackName': 'Película de prueba',
              'longDescription': '<b>Una</b>\nprueba de sinopsis.',
              'releaseDate': '2024-05-01T07:00:00Z',
              'artworkUrl100': 'https://is1-ssl.mzstatic.com/image/thumb/Video/100x100bb.jpg',
              'primaryGenreName': 'Action & Adventure',
              'trackViewUrl':
                  'https://itunes.apple.com/mx/movie/prueba/id1?uo=4',
              'previewUrl':
                  'https://video-ssl.itunes.apple.com/preview/prueba.m4v',
            },
            {
              'kind': 'song',
              'trackId': 2,
              'trackName': 'Una canción que no es película',
            },
            {
              'kind': 'feature-movie',
              'trackId': 3,
              'trackName': 'Película sin póster',
              'longDescription': 'Otra sinopsis.',
              'releaseDate': '2020-01-01T07:00:00Z',
              'primaryGenreName': 'Drama',
            },
          ],
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    final service = MovieService(client: client, apiKey: '', random: Random(1));
    final feed = await service.fetchMovies(action);

    expect(service.usesTmdb, isFalse);
    expect(feed.source, MovieSource.itunes);
    expect(feed.notice, isNull);
    expect(feed.movies, hasLength(2));
    expect(feed.movies.first.title, 'Película de prueba');
    expect(feed.movies.first.overview, 'Una prueba de sinopsis.');
    expect(feed.movies.first.year, '2024');
    expect(feed.movies.first.posterUrl, contains('600x600bb.jpg'));
    expect(feed.movies.first.rating, isNull);
    expect(
      feed.movies.first.watchPageUrl,
      'https://itunes.apple.com/mx/movie/prueba/id1?uo=4',
    );
    expect(
      feed.movies.first.trailerUrl,
      'https://video-ssl.itunes.apple.com/preview/prueba.m4v',
    );
    expect(feed.movies.last.posterUrl, isNull);
    expect(feed.movies.last.watchPageUrl, isNull);
  });

  test('iTunes reutiliza sus enlaces para «Dónde verla»', () async {
    final service = MovieService(
      client: MockClient((_) async => http.Response('{}', 500)),
      apiKey: '',
    );
    final movie = Movie(
      id: 1,
      title: 'Duna',
      overview: 'Sinopsis',
      year: '2021',
      genre: 'Sci-Fi',
      source: MovieSource.itunes,
      watchPageUrl: 'https://itunes.apple.com/mx/movie/duna/id1',
      trailerUrl: 'https://video-ssl.itunes.apple.com/preview/duna.m4v',
    );

    final options = await service.fetchWatchOptions(movie);

    expect(options.movieTitle, 'Duna');
    expect(options.trailerUrl, movie.trailerUrl);
    expect(options.watchPageUrl, movie.watchPageUrl);
    expect(options.groups, isEmpty);
    expect(options.notice, contains('Apple TV'));
  });

  test('TMDB devuelve tráiler oficial y plataformas por región', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'api.themoviedb.org');
      expect(request.url.path, '/3/movie/603');
      expect(request.url.queryParameters['api_key'], 'test-key');
      expect(
        request.url.queryParameters['append_to_response'],
        'videos,watch/providers',
      );
      return http.Response(
        jsonEncode({
          'id': 603,
          'videos': {
            'results': [
              {
                'site': 'YouTube',
                'type': 'Teaser',
                'key': 'teaser-en',
                'official': true,
                'iso_639_1': 'en',
              },
              {
                'site': 'YouTube',
                'type': 'Trailer',
                'key': 'trailer-es',
                'official': true,
                'iso_639_1': 'es',
              },
              {
                'site': 'Vimeo',
                'type': 'Trailer',
                'key': 'vimeo',
                'official': true,
              },
            ],
          },
          'watch/providers': {
            'results': {
              'MX': {
                'link': 'https://www.themoviedb.org/movie/603/watch?locale=MX',
                'flatrate': [
                  {'provider_name': 'Netflix', 'logo_path': '/netflix.jpg'},
                  {'provider_name': 'Max', 'logo_path': '/max.jpg'},
                ],
                'rent': [
                  {'provider_name': 'Apple TV', 'logo_path': '/apple.jpg'},
                ],
                'buy': [
                  {'provider_name': 'Prime Video', 'logo_path': '/prime.jpg'},
                ],
              },
            },
          },
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    final service = MovieService(client: client, apiKey: 'test-key');
    final movie = Movie(
      id: 603,
      title: 'Matrix',
      overview: 'Sinopsis',
      year: '1999',
      genre: 'Acción',
      source: MovieSource.tmdb,
      watchPageUrl: 'https://www.themoviedb.org/movie/603',
    );

    final options = await service.fetchWatchOptions(movie, region: 'mx');

    expect(options.trailerUrl, 'https://www.youtube.com/watch?v=trailer-es');
    expect(
      options.watchPageUrl,
      'https://www.themoviedb.org/movie/603/watch?locale=MX',
    );
    expect(options.groups.map((group) => group.kind), [
      WatchOfferKind.subscription,
      WatchOfferKind.rent,
      WatchOfferKind.buy,
    ]);
    expect(options.groups.first.providers.map((item) => item.name), [
      'Netflix',
      'Max',
    ]);
    expect(
      options.groups.first.providers.first.logoUrl,
      'https://image.tmdb.org/t/p/w92/netflix.jpg',
    );
    expect(options.notice, isNull);
  });

  test('TMDB avisa cuando no hay plataformas para la región', () async {
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode({
          'id': 550,
          'videos': {'results': <Object>[]},
          'watch/providers': {'results': <String, Object>{}},
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    final service = MovieService(client: client, apiKey: 'test-key');
    final movie = Movie(
      id: 550,
      title: 'Fight Club',
      overview: 'Sinopsis',
      year: '1999',
      genre: 'Drama',
      source: MovieSource.tmdb,
    );

    final options = await service.fetchWatchOptions(movie, region: 'AR');

    expect(options.trailerUrl, isNull);
    expect(options.groups, isEmpty);
    expect(
      options.watchPageUrl,
      'https://www.themoviedb.org/movie/550/watch?locale=AR',
    );
    expect(options.notice, contains('AR'));
  });

  test('TMDB se consulta con la clave y el género del ánimo', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'api.themoviedb.org');
      expect(request.url.path, '/3/discover/movie');
      expect(request.url.queryParameters['api_key'], 'test-key');
      expect(request.url.queryParameters['with_genres'], '28');
      return http.Response(
        jsonEncode({
          'results': [
            {
              'id': 603,
              'title': 'Matrix',
              'overview': 'Un hacker descubre la verdad.',
              'release_date': '1999-03-31',
              'poster_path': '/poster.jpg',
              'backdrop_path': '/backdrop.jpg',
              'vote_average': 8.2,
            },
          ],
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    final service = MovieService(client: client, apiKey: 'test-key');
    final feed = await service.fetchMovies(action);

    expect(service.usesTmdb, isTrue);
    expect(feed.source, MovieSource.tmdb);
    expect(feed.movies, hasLength(1));
    expect(feed.movies.first.title, 'Matrix');
    expect(feed.movies.first.year, '1999');
    expect(feed.movies.first.rating, 8.2);
    expect(
      feed.movies.first.posterUrl,
      'https://image.tmdb.org/t/p/w500/poster.jpg',
    );
    expect(
      feed.movies.first.backdropUrl,
      'https://image.tmdb.org/t/p/w780/backdrop.jpg',
    );
  });

  test('si TMDB falla se muestra iTunes con un aviso', () async {
    var tmdbCalled = false;
    var itunesCalled = false;
    final client = MockClient((request) async {
      if (request.url.host == 'api.themoviedb.org') {
        tmdbCalled = true;
        return http.Response('Unauthorized', 401, headers: _jsonHeaders);
      }
      if (request.url.host == 'itunes.apple.com') {
        itunesCalled = true;
        return http.Response(
          jsonEncode({
            'results': [
              {
                'kind': 'feature-movie',
                'trackId': 9,
                'trackName': 'Plan B',
                'shortDescription': 'La alternativa.',
                'releaseDate': '2022-01-01T07:00:00Z',
                'artworkUrl100': 'https://is1-ssl.mzstatic.com/image/thumb/Video/100x100bb.jpg',
              },
            ],
          }),
          200,
          headers: _jsonHeaders,
        );
      }
      return http.Response('Not found', 404);
    });

    final service = MovieService(client: client, apiKey: 'bad-key');
    final feed = await service.fetchMovies(action);

    expect(tmdbCalled, isTrue);
    expect(itunesCalled, isTrue);
    expect(feed.source, MovieSource.itunes);
    expect(feed.notice, isNotNull);
    expect(feed.movies.single.title, 'Plan B');
  });
}
