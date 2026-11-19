import 'package:flutter/material.dart';

class GeoPlace {
  const GeoPlace({
    required this.id,
    required this.name,
    required this.admin1,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  final int id;
  final String name;
  final String admin1;
  final String country;
  final double latitude;
  final double longitude;

  String get regionLabel {
    final parts = [admin1, country].where((part) => part.trim().isNotEmpty);
    return parts.join(', ');
  }
}

class CurrentWeather {
  const CurrentWeather({
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.precipitation,
    required this.windSpeed,
    required this.weatherCode,
    required this.isDay,
    required this.observedAt,
  });

  final double temperature;
  final double apparentTemperature;
  final double humidity;
  final double precipitation;
  final double windSpeed;
  final int weatherCode;
  final bool isDay;
  final DateTime observedAt;
}

class HourlyWeather {
  const HourlyWeather({
    required this.time,
    required this.temperature,
    required this.weatherCode,
  });

  final DateTime time;
  final double temperature;
  final int weatherCode;
}

class DailyWeather {
  const DailyWeather({
    required this.date,
    required this.weatherCode,
    required this.maxTemperature,
    required this.minTemperature,
    required this.precipitationProbability,
  });

  final DateTime date;
  final int weatherCode;
  final double maxTemperature;
  final double minTemperature;
  final int precipitationProbability;
}

class WeatherSnapshot {
  const WeatherSnapshot({
    required this.place,
    required this.current,
    required this.hourly,
    required this.daily,
    required this.fetchedAt,
  });

  final GeoPlace place;
  final CurrentWeather current;
  final List<HourlyWeather> hourly;
  final List<DailyWeather> daily;
  final DateTime fetchedAt;
}

class WeatherCondition {
  const WeatherCondition({
    required this.label,
    required this.icon,
    required this.gradient,
  });

  final String label;
  final IconData icon;
  final List<Color> gradient;
}

/// Traduce los códigos WMO de Open-Meteo a texto e iconos.
WeatherCondition weatherConditionFor(int code, {bool isDay = true}) {
  if (!isDay && (code == 0 || code == 1 || code == 2)) {
    return const WeatherCondition(
      label: 'Cielo despejado',
      icon: Icons.nightlight_round,
      gradient: [Color(0xFF30285C), Color(0xFF11152B)],
    );
  }

  return switch (code) {
    0 => const WeatherCondition(
      label: 'Despejado',
      icon: Icons.wb_sunny_rounded,
      gradient: [Color(0xFFE9A04A), Color(0xFFB94D35)],
    ),
    1 => const WeatherCondition(
      label: 'Mayormente despejado',
      icon: Icons.wb_sunny_outlined,
      gradient: [Color(0xFF4D86D8), Color(0xFF2C4B83)],
    ),
    2 => const WeatherCondition(
      label: 'Parcialmente nublado',
      icon: Icons.cloud_queue_rounded,
      gradient: [Color(0xFF5878AA), Color(0xFF293E61)],
    ),
    3 => const WeatherCondition(
      label: 'Nublado',
      icon: Icons.cloud_rounded,
      gradient: [Color(0xFF53647D), Color(0xFF27313F)],
    ),
    45 || 48 => const WeatherCondition(
      label: 'Niebla',
      icon: Icons.blur_on_rounded,
      gradient: [Color(0xFF62707E), Color(0xFF2A313A)],
    ),
    51 || 53 || 55 => const WeatherCondition(
      label: 'Llovizna',
      icon: Icons.grain_rounded,
      gradient: [Color(0xFF3A7295), Color(0xFF1D344A)],
    ),
    56 || 57 => const WeatherCondition(
      label: 'Llovizna helada',
      icon: Icons.ac_unit_rounded,
      gradient: [Color(0xFF5D89A8), Color(0xFF2B4358)],
    ),
    61 || 63 || 65 => const WeatherCondition(
      label: 'Lluvia',
      icon: Icons.water_drop_rounded,
      gradient: [Color(0xFF2E6C9B), Color(0xFF162E4A)],
    ),
    66 || 67 => const WeatherCondition(
      label: 'Lluvia helada',
      icon: Icons.ac_unit_rounded,
      gradient: [Color(0xFF4E7D9B), Color(0xFF253F55)],
    ),
    71 || 73 || 75 || 77 => const WeatherCondition(
      label: 'Nieve',
      icon: Icons.ac_unit_rounded,
      gradient: [Color(0xFF8CB8D8), Color(0xFF3E5D7B)],
    ),
    80 || 81 || 82 => const WeatherCondition(
      label: 'Chubascos',
      icon: Icons.grain_rounded,
      gradient: [Color(0xFF3A7699), Color(0xFF1B344C)],
    ),
    85 || 86 => const WeatherCondition(
      label: 'Chubascos de nieve',
      icon: Icons.ac_unit_rounded,
      gradient: [Color(0xFF84B1D0), Color(0xFF3A5673)],
    ),
    95 || 96 || 99 => const WeatherCondition(
      label: 'Tormenta eléctrica',
      icon: Icons.thunderstorm_rounded,
      gradient: [Color(0xFF5F4C9A), Color(0xFF251D3C)],
    ),
    _ => const WeatherCondition(
      label: 'Clima variable',
      icon: Icons.cloud_outlined,
      gradient: [Color(0xFF4A586E), Color(0xFF1C2431)],
    ),
  };
}
