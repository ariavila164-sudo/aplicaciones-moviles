import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:los_cuatro_retos/features/weather/weather_models.dart';
import 'package:los_cuatro_retos/features/weather/weather_service.dart';

const _jsonHeaders = {'content-type': 'application/json; charset=utf-8'};

void main() {
  test('busca una ciudad y parsea el clima actual, por horas y diario', () async {
    final client = MockClient((request) async {
      if (request.url.host == 'geocoding-api.open-meteo.com') {
        expect(request.url.queryParameters['name'], 'Guadalajara');
        expect(request.url.queryParameters['language'], 'es');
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

      if (request.url.host == 'api.open-meteo.com') {
        expect(request.url.path, '/v1/forecast');
        expect(request.url.queryParameters['latitude'], '20.67738');
        expect(request.url.queryParameters['timezone'], 'auto');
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
                '2026-11-13T11:00',
                '2026-11-13T12:00',
                '2026-11-13T13:00',
                '2026-11-13T14:00',
              ],
              'temperature_2m': [21.0, 22.0, 23.0, 24.0],
              'weather_code': [0, 1, 1, 2],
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
      }

      return http.Response('Not found', 404);
    });

    final service = WeatherService(client: client);
    final places = await service.searchPlaces('Guadalajara');

    expect(places, hasLength(1));
    expect(places.first.name, 'Guadalajara');
    expect(places.first.regionLabel, 'Estado de Jalisco, México');

    final snapshot = await service.fetchWeather(places.first);

    expect(snapshot.current.temperature, 22.7);
    expect(snapshot.current.humidity, 43);
    expect(snapshot.current.isDay, isTrue);
    expect(snapshot.hourly, hasLength(2));
    expect(snapshot.hourly.first.time.hour, 13);
    expect(snapshot.hourly.last.temperature, 24.0);
    expect(snapshot.daily, hasLength(2));
    expect(snapshot.daily.first.maxTemperature, 24.9);
    expect(snapshot.daily.first.precipitationProbability, 20);
  });

  test('devuelve una lista vacía si la ciudad no existe', () async {
    final client = MockClient((_) async {
      return http.Response(jsonEncode({}), 200, headers: _jsonHeaders);
    });
    final service = WeatherService(client: client);

    expect(await service.searchPlaces('Ciudad Inventada'), isEmpty);
  });

  test('traduce los códigos WMO a etiquetas en español', () {
    expect(weatherConditionFor(0).label, 'Despejado');
    expect(weatherConditionFor(3).label, 'Nublado');
    expect(weatherConditionFor(61).label, 'Lluvia');
    expect(weatherConditionFor(95).label, 'Tormenta eléctrica');
    expect(
      weatherConditionFor(0, isDay: false).label,
      'Cielo despejado',
    );
  });
}
