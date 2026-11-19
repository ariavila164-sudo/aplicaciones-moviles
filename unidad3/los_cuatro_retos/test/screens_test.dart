import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:los_cuatro_retos/core/theme.dart';
import 'package:los_cuatro_retos/features/crypto/crypto_screen.dart';
import 'package:los_cuatro_retos/features/crypto/crypto_service.dart';
import 'package:los_cuatro_retos/features/memes/memes_screen.dart';
import 'package:los_cuatro_retos/features/movies/movie_service.dart';
import 'package:los_cuatro_retos/features/movies/movies_screen.dart';
import 'package:los_cuatro_retos/features/weather/weather_screen.dart';
import 'package:los_cuatro_retos/features/weather/weather_service.dart';

const _jsonHeaders = {'content-type': 'application/json; charset=utf-8'};

Future<void> _pumpScreen(
  WidgetTester tester,
  Widget screen, {
  Size size = const Size(430, 1200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(),
      debugShowCheckedModeBanner: false,
      home: screen,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('la pantalla de cine muestra tarjeta, banner y acciones', (
    tester,
  ) async {
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode({
          'results': [
            {
              'kind': 'feature-movie',
              'trackId': 1,
              'trackName': 'Matrix',
              'longDescription': 'Una hacker descubre la verdad.',
              'releaseDate': '1999-03-31T07:00:00Z',
              'artworkUrl100': 'https://is1-ssl.mzstatic.com/image/thumb/Video/100x100bb.jpg',
              'primaryGenreName': 'Action & Adventure',
              'trackViewUrl':
                  'https://itunes.apple.com/mx/movie/matrix/id1?uo=4',
              'previewUrl':
                  'https://video-ssl.itunes.apple.com/preview/matrix.m4v',
            },
            {
              'kind': 'feature-movie',
              'trackId': 2,
              'trackName': 'Dune',
              'longDescription': 'El desierto esconde secretos.',
              'releaseDate': '2021-10-22T07:00:00Z',
              'artworkUrl100': 'https://is1-ssl.mzstatic.com/image/thumb/Video/100x100bb.jpg',
              'primaryGenreName': 'Sci-Fi',
              'trackViewUrl': 'https://itunes.apple.com/mx/movie/dune/id2?uo=4',
              'previewUrl':
                  'https://video-ssl.itunes.apple.com/preview/dune.m4v',
            },
          ],
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    await _pumpScreen(
      tester,
      MoviesScreen(
        service: MovieService(client: client, apiKey: ''),
      ),
      size: const Size(430, 1100),
    );

    expect(find.text('¿Qué vemos hoy?'), findsOneWidget);
    expect(find.text('Dónde verla'), findsOneWidget);
    expect(find.text('Otra al azar'), findsOneWidget);
    expect(find.text('Modo sin clave'), findsOneWidget);
    expect(find.text('Más para tu ánimo'), findsOneWidget);
    expect(find.text('2 películas para elegir'), findsOneWidget);

    await tester.ensureVisible(find.text('Dónde verla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dónde verla'));
    await tester.pumpAndSettle();

    expect(find.text('Ver tráiler'), findsOneWidget);
    expect(find.text('Abrir ficha en Apple TV'), findsOneWidget);
    expect(
      find.textContaining('Esta app no transmite películas completas'),
      findsOneWidget,
    );
  });

  testWidgets('la pantalla del clima muestra ciudad y pronósticos', (
    tester,
  ) async {
    final client = MockClient((request) async {
      if (request.url.host == 'geocoding-api.open-meteo.com') {
        return http.Response(
          jsonEncode({
            'results': [
              {
                'id': 4005539,
                'name': 'Guadalajara',
                'latitude': 20.67738,
                'longitude': -103.34749,
                'country': 'México',
                'admin1': 'Estado de Jalisco',
              },
            ],
          }),
          200,
          headers: _jsonHeaders,
        );
      }
      return http.Response(
        jsonEncode({
          'current': {
            'time': '2026-11-13T12:30',
            'temperature_2m': 22.7,
            'relative_humidity_2m': 43,
            'apparent_temperature': 23.4,
            'is_day': 1,
            'precipitation': 0.0,
            'weather_code': 1,
            'wind_speed_10m': 3.6,
          },
          'hourly': {
            'time': [
              '2026-11-13T13:00',
              '2026-11-13T14:00',
              '2026-11-13T15:00',
            ],
            'temperature_2m': [23.0, 24.0, 25.0],
            'weather_code': [1, 2, 0],
          },
          'daily': {
            'time': ['2026-11-13', '2026-11-14'],
            'weather_code': [51, 3],
            'temperature_2m_max': [24.9, 26.1],
            'temperature_2m_min': [13.5, 13.8],
            'precipitation_probability_max': [20, 0],
          },
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    await _pumpScreen(
      tester,
      WeatherScreen(service: WeatherService(client: client)),
      size: const Size(430, 1400),
    );

    expect(find.text('Guadalajara'), findsWidgets);
    expect(find.text('Estado de Jalisco, México'), findsOneWidget);
    expect(find.text('Mayormente despejado'), findsOneWidget);
    expect(find.text('Humedad'), findsOneWidget);
    expect(find.text('Viento'), findsOneWidget);
    expect(find.text('Próximas horas'), findsOneWidget);
    expect(find.text('Próximos días'), findsOneWidget);
    expect(find.text('Hoy'), findsOneWidget);
  });

  testWidgets('la pantalla de crypto convierte el monto al instante', (
    tester,
  ) async {
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode({
          'bitcoin': {'usd': 68855, 'usd_24h_change': -4.24},
          'ethereum': {'usd': 1938.97, 'usd_24h_change': 1.35},
          'solana': {'usd': 79.98, 'usd_24h_change': 2.1},
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    await _pumpScreen(
      tester,
      CryptoScreen(service: CryptoService(client: client)),
      size: const Size(900, 1600),
    );

    expect(find.text('Bitcoin'), findsOneWidget);
    expect(find.text('Ethereum'), findsOneWidget);
    expect(find.text('Solana'), findsOneWidget);
    expect(find.text(r'Con $100.00 comprarías'), findsNWidgets(3));

    await tester.enterText(find.byType(TextField), '250');
    await tester.pump();
    expect(find.text(r'Con $250.00 comprarías'), findsNWidgets(3));
  });

  testWidgets('la pantalla de memes muestra el editor y los filtros', (
    tester,
  ) async {
    await _pumpScreen(tester, const MemesScreen(), size: const Size(430, 1200));

    expect(find.text('Un gato.\nTu frase.'), findsOneWidget);
    expect(find.text('Generar otro meme'), findsOneWidget);
    expect(find.text('Original'), findsWidgets);
    expect(find.text('Mono'), findsOneWidget);
    expect(find.text('Blur'), findsOneWidget);
    expect(find.text('Ver URL generada'), findsOneWidget);
  });
}
