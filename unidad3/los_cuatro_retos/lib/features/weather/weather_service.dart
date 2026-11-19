import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import 'weather_models.dart';

class WeatherApiException implements Exception {
  const WeatherApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class WeatherService {
  WeatherService({
    http.Client? client,
    this.timeout = const Duration(seconds: 16),
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;

  Future<List<GeoPlace>> searchPlaces(String query) async {
    final name = query.trim();
    if (name.isEmpty) return const [];

    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': name,
      'count': '5',
      'language': 'es',
      'format': 'json',
    });

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw WeatherApiException(
        'No pudimos buscar la ciudad (${response.statusCode}).',
      );
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const WeatherApiException('El buscador devolvió una respuesta inesperada.');
    }

    final results = body['results'];
    if (results is! List) return const [];

    final places = <GeoPlace>[];
    for (var index = 0; index < results.length; index++) {
      final raw = results[index];
      if (raw is! Map<String, dynamic>) continue;
      final latitude = (raw['latitude'] as num?)?.toDouble();
      final longitude = (raw['longitude'] as num?)?.toDouble();
      final placeName = (raw['name'] ?? '').toString().trim();
      if (latitude == null || longitude == null || placeName.isEmpty) continue;

      places.add(
        GeoPlace(
          id: (raw['id'] as num?)?.toInt() ?? index,
          name: placeName,
          admin1: (raw['admin1'] ?? '').toString(),
          country: (raw['country'] ?? '').toString(),
          latitude: latitude,
          longitude: longitude,
        ),
      );
    }
    return places;
  }

  Future<WeatherSnapshot> fetchWeather(GeoPlace place) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': place.latitude.toString(),
      'longitude': place.longitude.toString(),
      'current':
          'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,'
          'precipitation,weather_code,wind_speed_10m',
      'hourly': 'temperature_2m,weather_code',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,'
          'precipitation_probability_max',
      'timezone': 'auto',
      'forecast_days': '6',
    });

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw WeatherApiException(
        'El clima no está disponible ahora (${response.statusCode}).',
      );
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const WeatherApiException('Open-Meteo devolvió una respuesta inesperada.');
    }

    final currentRaw = body['current'];
    if (currentRaw is! Map<String, dynamic>) {
      throw const WeatherApiException('La API no envió el clima actual.');
    }

    final observedAt = DateTime.tryParse(
      (currentRaw['time'] ?? '').toString(),
    ) ?? DateTime.now();

    final current = CurrentWeather(
      temperature: _asDouble(currentRaw['temperature_2m']),
      apparentTemperature: _asDouble(currentRaw['apparent_temperature']),
      humidity: _asDouble(currentRaw['relative_humidity_2m']),
      precipitation: _asDouble(currentRaw['precipitation']),
      windSpeed: _asDouble(currentRaw['wind_speed_10m']),
      weatherCode: _asInt(currentRaw['weather_code']),
      isDay: _asInt(currentRaw['is_day']) == 1,
      observedAt: observedAt,
    );

    final allHourly = _parseHourly(body['hourly']);
    final upcoming = allHourly
        .where((hour) => hour.time.isAfter(observedAt))
        .take(12)
        .toList(growable: false);

    final daily = _parseDaily(body['daily']);

    return WeatherSnapshot(
      place: place,
      current: current,
      hourly: upcoming.isEmpty
          ? allHourly.take(12).toList(growable: false)
          : upcoming,
      daily: daily,
      fetchedAt: DateTime.now(),
    );
  }

  List<HourlyWeather> _parseHourly(dynamic raw) {
    if (raw is! Map<String, dynamic>) return const [];
    final times = (raw['time'] as List?) ?? const [];
    final temperatures = (raw['temperature_2m'] as List?) ?? const [];
    final codes = (raw['weather_code'] as List?) ?? const [];
    final count = min(times.length, min(temperatures.length, codes.length));

    return List<HourlyWeather?>.generate(count, (index) {
      final time = DateTime.tryParse(times[index].toString());
      if (time == null) return null;
      return HourlyWeather(
        time: time,
        temperature: _asDouble(temperatures[index]),
        weatherCode: _asInt(codes[index]),
      );
    }).whereType<HourlyWeather>().toList(growable: false);
  }

  List<DailyWeather> _parseDaily(dynamic raw) {
    if (raw is! Map<String, dynamic>) return const [];
    final dates = (raw['time'] as List?) ?? const [];
    final codes = (raw['weather_code'] as List?) ?? const [];
    final maximums = (raw['temperature_2m_max'] as List?) ?? const [];
    final minimums = (raw['temperature_2m_min'] as List?) ?? const [];
    final rain = (raw['precipitation_probability_max'] as List?) ?? const [];
    final count = [
      dates.length,
      codes.length,
      maximums.length,
      minimums.length,
      rain.length,
    ].reduce((a, b) => min(a, b));

    return List<DailyWeather?>.generate(count, (index) {
      final date = DateTime.tryParse(dates[index].toString());
      if (date == null) return null;
      return DailyWeather(
        date: date,
        weatherCode: _asInt(codes[index]),
        maxTemperature: _asDouble(maximums[index]),
        minTemperature: _asDouble(minimums[index]),
        precipitationProbability: _asInt(rain[index]),
      );
    }).whereType<DailyWeather>().toList(growable: false);
  }

  double _asDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse('$value') ?? 0;
  }

  int _asInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse('$value') ?? 0;
  }
}
