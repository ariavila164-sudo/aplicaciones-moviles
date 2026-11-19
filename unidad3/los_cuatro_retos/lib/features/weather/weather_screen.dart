import 'package:flutter/material.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'weather_models.dart';
import 'weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key, this.service});

  final WeatherService? service;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late final WeatherService _service = widget.service ?? WeatherService();
  final TextEditingController _searchController = TextEditingController(
    text: 'Guadalajara',
  );

  WeatherSnapshot? _weather;
  bool _searching = false;
  bool _loading = true;
  String? _error;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _loadCity('Guadalajara');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCity(String raw) async {
    final query = raw.trim();
    if (query.isEmpty || _searching) return;

    final searchId = ++_requestId;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _searching = true;
      _error = null;
      if (_weather == null) _loading = true;
    });

    try {
      final places = await _service.searchPlaces(query);
      if (!mounted || searchId != _requestId) return;

      if (places.isEmpty) {
        setState(() {
          _searching = false;
          _loading = false;
          if (_weather == null) {
            _error = 'No encontramos «$query». Prueba con otra ciudad.';
          }
        });
        if (_weather != null) {
          showAppSnackBar(
            context,
            'No encontramos «$query». Prueba con otra ciudad.',
            icon: Icons.location_off_rounded,
          );
        }
        return;
      }

      setState(() => _searching = false);
      GeoPlace? place = places.first;
      if (places.length > 1) {
        place = await _pickPlace(places);
        if (!mounted || searchId != _requestId) return;
      }
      if (place == null) {
        if (_weather == null) {
          setState(() => _loading = false);
        }
        return;
      }

      await _loadWeather(place);
    } catch (error) {
      if (!mounted || searchId != _requestId) return;
      setState(() {
        _searching = false;
        _loading = false;
        if (_weather == null) _error = _messageFor(error);
      });
      if (_weather != null) {
        showAppSnackBar(context, _messageFor(error), icon: Icons.cloud_off_rounded);
      }
    }
  }

  Future<void> _loadWeather(GeoPlace place) async {
    final requestId = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
      _searchController.text = place.name;
    });

    try {
      final snapshot = await _service.fetchWeather(place);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _weather = snapshot;
        _loading = false;
        _searching = false;
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _loading = false;
        _searching = false;
        if (_weather == null) _error = _messageFor(error);
      });
      if (_weather != null) {
        showAppSnackBar(context, _messageFor(error), icon: Icons.cloud_off_rounded);
      }
    }
  }

  String _messageFor(Object error) {
    if (error is WeatherApiException) return error.message;
    return 'No pudimos consultar el clima. Revisa tu conexión e inténtalo de nuevo.';
  }

  Future<GeoPlace?> _pickPlace(List<GeoPlace> places) {
    return showModalBottomSheet<GeoPlace>(
      context: context,
      useSafeArea: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const Eyebrow('Open-Meteo', color: AppColors.cyan),
              const SizedBox(height: 8),
              Text(
                '¿Cuál de estas?',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 380),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: places.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return Material(
                      color: AppColors.surfaceHigh,
                      borderRadius: BorderRadius.circular(16),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onTap: () => Navigator.pop(context, place),
                        leading: const Icon(
                          Icons.location_on_rounded,
                          color: AppColors.cyan,
                        ),
                        title: Text(
                          place.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(place.regionLabel),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.muted,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _refresh() {
    if (_loading) return;
    final current = _weather;
    if (current == null) {
      _loadCity('Guadalajara');
    } else {
      _loadWeather(current.place);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        accent: AppColors.cyan,
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text('Reto 03 · Clima'),
                actions: [
                  IconButton(
                    tooltip: 'Actualizar clima',
                    onPressed: _loading ? null : _refresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(22, 4, 22, 36),
                      children: [
                        const Eyebrow('Reto 03 · OPEN-METEO', color: AppColors.cyan),
                        const SizedBox(height: 12),
                        Text(
                          'El clima,\nsin ruido.',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            height: 1.02,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Busca una ciudad y mira el presente, las próximas '
                          'horas y el pronóstico de los siguientes días.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        _SearchBar(
                          controller: _searchController,
                          searching: _searching,
                          onSearch: () => _loadCity(_searchController.text),
                        ),
                        const SizedBox(height: 20),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 280),
                          child: _buildWeather(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeather(BuildContext context) {
    final weather = _weather;

    if (weather == null) {
      if (_error != null) {
        return ErrorPanel(
          key: const ValueKey('weather-error'),
          title: 'No hay clima a la vista',
          message: _error!,
          onRetry: () => _loadCity('Guadalajara'),
        );
      }
      if (!_loading) {
        return SurfacePanel(
          key: const ValueKey('weather-idle'),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.cyan.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.travel_explore_rounded,
                  color: AppColors.cyan,
                  size: 27,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '¿A dónde vamos?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Escribe una ciudad arriba y consulta su clima.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      }
      return LoadingPanel(
        key: const ValueKey('weather-loading'),
        label: _searching ? 'Buscando tu ciudad…' : 'Consultando el clima…',
        height: 380,
      );
    }

    return Column(
      key: ValueKey('weather-${weather.place.id}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_loading)
          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: LinearProgressIndicator(
              minHeight: 2,
              backgroundColor: AppColors.surfaceHigh,
            ),
          ),
        _WeatherHero(snapshot: weather),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                icon: Icons.water_drop_rounded,
                label: 'Humedad',
                value: '${weather.current.humidity.round()}%',
                color: AppColors.cyan,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MetricCard(
                icon: Icons.air_rounded,
                label: 'Viento',
                value: '${weather.current.windSpeed.round()} km/h',
                color: AppColors.mint,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MetricCard(
                icon: Icons.umbrella_rounded,
                label: 'Lluvia',
                value: weather.daily.isEmpty
                    ? '${weather.current.precipitation.toStringAsFixed(1)} mm'
                    : '${weather.daily.first.precipitationProbability}%',
                color: AppColors.violet,
              ),
            ),
          ],
        ),
        if (weather.hourly.isNotEmpty) ...[
          const SizedBox(height: 30),
          const SectionHeading(
            title: 'Próximas horas',
            subtitle: 'Temperatura y condición cada hora',
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 112,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: weather.hourly.length,
              separatorBuilder: (_, _) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                return _HourTile(
                  hour: weather.hourly[index],
                  highlighted: index == 0,
                );
              },
            ),
          ),
        ],
        if (weather.daily.isNotEmpty) ...[
          const SizedBox(height: 30),
          const SectionHeading(
            title: 'Próximos días',
            subtitle: 'Máxima, mínima y probabilidad de lluvia',
          ),
          const SizedBox(height: 14),
          _DailyList(days: weather.daily),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            const InfoPill(
              label: 'Open-Meteo',
              icon: Icons.public_rounded,
              color: AppColors.cyan,
            ),
            const Spacer(),
            Text(
              'Actualizado ${hourMinute(weather.fetchedAt)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.searching,
    required this.onSearch,
  });

  final TextEditingController controller;
  final bool searching;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            enabled: !searching,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => onSearch(),
            decoration: const InputDecoration(
              hintText: 'Ciudad, por ejemplo Guadalajara',
              prefixIcon: Icon(Icons.search_rounded, size: 21),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 54,
          height: 54,
          child: FilledButton(
            onPressed: searching ? null : onSearch,
            style: FilledButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
            ),
            child: searching
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.arrow_forward_rounded, size: 21),
          ),
        ),
      ],
    );
  }
}

class _WeatherHero extends StatelessWidget {
  const _WeatherHero({required this.snapshot});

  final WeatherSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final current = snapshot.current;
    final condition = weatherConditionFor(
      current.weatherCode,
      isDay: current.isDay,
    );
    final today = snapshot.daily.isEmpty ? null : snapshot.daily.first;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: condition.gradient,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        boxShadow: [
          BoxShadow(
            color: condition.gradient.first.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned(
              top: -26,
              right: -22,
              child: Icon(
                condition.icon,
                size: 190,
                color: Colors.white.withValues(alpha: 0.09),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.location_on_rounded,
                          color: Colors.white,
                          size: 19,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              snapshot.place.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              snapshot.place.regionLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      InfoPill(
                        label: 'AHORA',
                        icon: Icons.access_time_rounded,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: '${current.temperature.round()}',
                          children: [
                            TextSpan(
                              text: '°C',
                              style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.w700,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 68,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -2,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.13),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(condition.icon, color: Colors.white, size: 32),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    condition.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _HeroStat(
                        label: 'Sensación',
                        value: '${current.apparentTemperature.round()}°',
                      ),
                      _heroDivider(),
                      _HeroStat(
                        label: 'Máxima',
                        value: today == null ? '—' : '${today.maxTemperature.round()}°',
                      ),
                      _heroDivider(),
                      _HeroStat(
                        label: 'Mínima',
                        value: today == null ? '—' : '${today.minTemperature.round()}°',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroDivider() {
    return Container(
      width: 1,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 18),
      color: Colors.white.withValues(alpha: 0.18),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.all(14),
      radius: 18,
      color: AppColors.surface.withValues(alpha: 0.86),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _HourTile extends StatelessWidget {
  const _HourTile({required this.hour, required this.highlighted});

  final HourlyWeather hour;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final condition = weatherConditionFor(
      hour.weatherCode,
      isDay: hour.time.hour >= 6 && hour.time.hour < 19,
    );
    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: highlighted
            ? AppColors.cyan.withValues(alpha: 0.11)
            : AppColors.surface.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: highlighted
              ? AppColors.cyan.withValues(alpha: 0.35)
              : AppColors.border,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            hourLabel(hour.time),
            style: TextStyle(
              color: highlighted ? AppColors.cyan : AppColors.muted,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Icon(condition.icon, color: AppColors.text, size: 19),
          const SizedBox(height: 8),
          Text(
            '${hour.temperature.round()}°',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _DailyList extends StatelessWidget {
  const _DailyList({required this.days});

  final List<DailyWeather> days;

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      radius: 22,
      child: Column(
        children: [
          for (var index = 0; index < days.length; index++) ...[
            _DayRow(day: days[index], index: index),
            if (index != days.length - 1)
              const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day, required this.index});

  final DailyWeather day;
  final int index;

  @override
  Widget build(BuildContext context) {
    final condition = weatherConditionFor(day.weatherCode);
    final label = index == 0 ? 'Hoy' : _capitalize(weekdayShort(day.date));

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          SizedBox(
            width: 58,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: index == 0 ? FontWeight.w700 : FontWeight.w600,
                color: index == 0 ? AppColors.text : AppColors.muted,
              ),
            ),
          ),
          Icon(condition.icon, size: 19, color: AppColors.text.withValues(alpha: 0.8)),
          const SizedBox(width: 9),
          SizedBox(
            width: 48,
            child: day.precipitationProbability > 0
                ? Row(
                    children: [
                      const Icon(
                        Icons.water_drop_rounded,
                        size: 11,
                        color: AppColors.cyan,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${day.precipitationProbability}%',
                        style: const TextStyle(
                          color: AppColors.cyan,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
          const Spacer(),
          Text(
            '${day.maxTemperature.round()}°',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 28,
            child: Text(
              '${day.minTemperature.round()}°',
              textAlign: TextAlign.right,
              style: const TextStyle(color: AppColors.muted, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
