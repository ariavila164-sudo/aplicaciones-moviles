import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/links.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'movie_models.dart';
import 'movie_service.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key, this.service});

  final MovieService? service;

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  late final MovieService _service = widget.service ?? MovieService();
  final Random _random = Random();

  MovieMood _mood = movieMoods.first;
  MovieFeed? _feed;
  bool _loading = true;
  String? _error;
  int _featuredIndex = 0;
  int _requestId = 0;

  Movie? get _featured {
    final movies = _feed?.movies;
    if (movies == null || movies.isEmpty) return null;
    return movies[_featuredIndex % movies.length];
  }

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies({MovieMood? mood, bool showLoader = true}) async {
    final targetMood = mood ?? _mood;
    final requestId = ++_requestId;

    setState(() {
      _mood = targetMood;
      _error = null;
      if (showLoader) _loading = true;
    });

    try {
      final feed = await _service.fetchMovies(targetMood);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _feed = feed;
        _loading = false;
        _featuredIndex = feed.movies.length == 1
            ? 0
            : _random.nextInt(feed.movies.length);
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      final message = error is MovieApiException
          ? error.message
          : 'Algo salió mal al buscar películas.';
      if (_feed != null && !showLoader) {
        showAppSnackBar(context, message, icon: Icons.cloud_off_rounded);
        return;
      }
      setState(() {
        _loading = false;
        _error = message;
      });
    }
  }

  void _shuffle() {
    final movies = _feed?.movies;
    if (movies == null || movies.length <= 1) {
      showAppSnackBar(
        context,
        'No hay más películas para este ánimo. Prueba otro.',
        icon: Icons.movie_outlined,
      );
      return;
    }
    var next = _featuredIndex;
    while (next == _featuredIndex) {
      next = _random.nextInt(movies.length);
    }
    setState(() => _featuredIndex = next);
  }

  Future<void> _configureKey() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => const _ApiKeyDialog(),
    );
    if (saved == true && mounted) {
      await _loadMovies();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        accent: AppColors.violet,
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text('Reto 01 · Cine'),
                actions: [
                  IconButton(
                    tooltip: _service.usesTmdb
                        ? 'Cambiar API key de TMDB'
                        : 'Conectar API key de TMDB',
                    onPressed: _configureKey,
                    icon: Icon(
                      _service.usesTmdb
                          ? Icons.key_rounded
                          : Icons.key_off_rounded,
                      color: _service.usesTmdb
                          ? AppColors.mint
                          : AppColors.muted,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Actualizar',
                    onPressed: () => _loadMovies(showLoader: false),
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: RefreshIndicator(
                      onRefresh: () => _loadMovies(showLoader: false),
                      edgeOffset: 8,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(22, 4, 22, 36),
                        children: [
                          const Eyebrow('Reto 01 · TMDB + iTunes'),
                          const SizedBox(height: 12),
                          Text(
                            '¿Qué vemos hoy?',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Elige tu estado de ánimo. Nosotros buscamos una '
                            'película al azar para acompañarlo.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 22),
                          _MoodSelector(
                            selected: _mood,
                            onSelected: (mood) {
                              if (mood.id != _mood.id) {
                                _loadMovies(mood: mood);
                              }
                            },
                          ),
                          const SizedBox(height: 18),
                          if (!_service.usesTmdb)
                            _SourceBanner(onConnect: _configureKey)
                          else if (_feed?.notice != null)
                            _NoticeBanner(message: _feed!.notice!),
                          if (!_service.usesTmdb || _feed?.notice != null)
                            const SizedBox(height: 18),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 280),
                            switchInCurve: Curves.easeOutCubic,
                            child: _buildBody(context),
                          ),
                        ],
                      ),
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

  Widget _buildBody(BuildContext context) {
    if (_loading) {
      return const LoadingPanel(
        key: ValueKey('loading'),
        label: 'Buscando películas…',
        height: 420,
      );
    }
    if (_error != null) {
      return ErrorPanel(
        key: const ValueKey('error'),
        title: 'La cartelera se quedó en blanco',
        message: _error!,
        onRetry: _loadMovies,
      );
    }

    final feed = _feed;
    final movie = _featured;
    if (feed == null || movie == null) {
      return const SizedBox.shrink();
    }

    final otherMovies = feed.movies
        .where((item) => item.id != movie.id)
        .toList(growable: false);

    return Column(
      key: ValueKey('content-${movie.id}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(
          title: _mood.tagline,
          subtitle: '${feed.movies.length} películas para elegir',
          trailing: InfoPill(
            label: feed.source.label,
            icon: Icons.bolt_rounded,
            color: feed.source == MovieSource.tmdb
                ? AppColors.mint
                : AppColors.amber,
          ),
        ),
        const SizedBox(height: 14),
        _FeaturedMovieCard(movie: movie, moodColor: _mood.color),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => _showWatchOptions(movie),
          icon: const Icon(Icons.play_circle_fill_rounded, size: 22),
          label: const Text('Dónde verla'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _shuffle,
                icon: const Icon(Icons.casino_rounded, size: 20),
                label: const Text('Otra al azar'),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton(
              onPressed: () => _showDetails(movie),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(54, 48),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Icon(Icons.subject_rounded, size: 21),
            ),
          ],
        ),
        if (otherMovies.isNotEmpty) ...[
          const SizedBox(height: 30),
          const SectionHeading(
            title: 'Más para tu ánimo',
            subtitle: 'Toca un póster para verlo arriba',
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 246,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: otherMovies.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = otherMovies[index];
                return _PosterTile(
                  movie: item,
                  onTap: () {
                    final indexInFeed = feed.movies.indexWhere(
                      (candidate) => candidate.id == item.id,
                    );
                    if (indexInFeed >= 0) {
                      setState(() => _featuredIndex = indexInFeed);
                    }
                  },
                );
              },
            ),
          ),
        ],
        const SizedBox(height: 22),
        InfoPill(
          label: feed.source == MovieSource.tmdb
              ? 'Datos y pósters de TMDB'
              : 'Pósters y sinopsis vía iTunes',
          color: AppColors.muted,
          icon: Icons.info_outline_rounded,
        ),
      ],
    );
  }

  void _showWatchOptions(Movie movie) {
    final countryCode = Localizations.localeOf(context).countryCode?.trim();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return _WatchSheet(
          movie: movie,
          service: _service,
          region: countryCode == null || countryCode.isEmpty
              ? 'MX'
              : countryCode.toUpperCase(),
          accent: _mood.color,
        );
      },
    );
  }

  void _showDetails(Movie movie) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.68,
          minChildSize: 0.4,
          maxChildSize: 0.92,
          builder: (context, controller) {
            return ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 34),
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
                const SizedBox(height: 24),
                const Eyebrow('Sinopsis'),
                const SizedBox(height: 10),
                Text(
                  movie.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    InfoPill(
                      label: movie.year,
                      icon: Icons.calendar_today_rounded,
                      color: AppColors.muted,
                    ),
                    InfoPill(
                      label: movie.genre,
                      icon: Icons.local_movies_rounded,
                      color: _mood.color,
                    ),
                    if (movie.rating != null)
                      InfoPill(
                        label: '${movie.rating!.toStringAsFixed(1)} / 10',
                        icon: Icons.star_rounded,
                        color: AppColors.amber,
                      ),
                    InfoPill(
                      label: movie.source.label,
                      icon: Icons.cloud_outlined,
                      color: AppColors.mint,
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  movie.overview,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14.5,
                    height: 1.65,
                    color: AppColors.text.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 26),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _showWatchOptions(movie);
                  },
                  icon: const Icon(Icons.play_circle_fill_rounded, size: 21),
                  label: const Text('Dónde verla'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _shuffle();
                  },
                  icon: const Icon(Icons.casino_rounded, size: 20),
                  label: const Text('Probar con otra'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _MoodSelector extends StatelessWidget {
  const _MoodSelector({required this.selected, required this.onSelected});

  final MovieMood selected;
  final ValueChanged<MovieMood> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final mood in movieMoods) ...[
            _MoodChip(
              mood: mood,
              selected: mood.id == selected.id,
              onTap: () => onSelected(mood),
            ),
            if (mood != movieMoods.last) const SizedBox(width: 9),
          ],
        ],
      ),
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({
    required this.mood,
    required this.selected,
    required this.onTap,
  });

  final MovieMood mood;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(99),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            gradient: selected
                ? LinearGradient(
                    colors: [
                      mood.color.withValues(alpha: 0.95),
                      mood.color.withValues(alpha: 0.62),
                    ],
                  )
                : null,
            color: selected ? null : AppColors.surface,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(
              color: selected
                  ? mood.color.withValues(alpha: 0.9)
                  : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Icon(
                mood.icon,
                size: 17,
                color: selected ? Colors.white : mood.color,
              ),
              const SizedBox(width: 7),
              Text(
                mood.label,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.muted,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedMovieCard extends StatelessWidget {
  const _FeaturedMovieCard({required this.movie, required this.moodColor});

  final Movie movie;
  final Color moodColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 444,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _MovieImage(
              url: movie.backdropUrl ?? movie.posterUrl,
              fallbackColors: [moodColor, AppColors.surface],
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x99000000),
                    Color(0x00000000),
                    Color(0xDD070912),
                    Color(0xFF070912),
                  ],
                  stops: [0, 0.32, 0.72, 1],
                ),
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                children: [
                  InfoPill(
                    label: movie.source.label,
                    icon: Icons.bolt_rounded,
                    color: Colors.white,
                  ),
                  const Spacer(),
                  if (movie.rating != null && movie.rating! > 0)
                    InfoPill(
                      label: movie.rating!.toStringAsFixed(1),
                      icon: Icons.star_rounded,
                      color: AppColors.amber,
                    ),
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoPill(label: movie.genre, color: moodColor),
                  const SizedBox(height: 10),
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 27,
                      shadows: const [
                        Shadow(color: Colors.black54, blurRadius: 12),
                      ],
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 13,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        movie.year,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.local_movies_rounded,
                        size: 14,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Película',
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 11),
                  Text(
                    movie.overview,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.text.withValues(alpha: 0.78),
                      fontSize: 12.5,
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PosterTile extends StatelessWidget {
  const _PosterTile({required this.movie, required this.onTap});

  final Movie movie;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 134,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 2 / 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _MovieImage(
                      url: movie.posterUrl,
                      fallbackColors: [AppColors.violet, AppColors.surfaceHigh],
                    ),
                    if (movie.rating != null && movie.rating! > 0)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: InfoPill(
                          label: movie.rating!.toStringAsFixed(1),
                          icon: Icons.star_rounded,
                          color: AppColors.amber,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              movie.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieImage extends StatelessWidget {
  const _MovieImage({required this.url, required this.fallbackColors});

  final String? url;
  final List<Color> fallbackColors;

  @override
  Widget build(BuildContext context) {
    final fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            fallbackColors.first.withValues(alpha: 0.72),
            AppColors.surfaceHigh,
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.movie_creation_outlined,
          size: 48,
          color: Colors.white.withValues(alpha: 0.55),
        ),
      ),
    );

    if (url == null || url!.isEmpty) return fallback;
    return Image.network(
      url!,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
      loadingBuilder: (context, child, progress) {
        return progress == null ? child : fallback;
      },
    );
  }
}

class _SourceBanner extends StatelessWidget {
  const _SourceBanner({required this.onConnect});

  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.all(15),
      radius: 18,
      color: AppColors.amber.withValues(alpha: 0.07),
      borderColor: AppColors.amber.withValues(alpha: 0.24),
      child: Row(
        children: [
          const Icon(Icons.key_off_rounded, color: AppColors.amber, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Modo sin clave',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
                const SizedBox(height: 2),
                Text(
                  'Estás viendo la cartelera de iTunes. Conecta TMDB para tendencias y ratings.',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(fontSize: 11.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(onPressed: onConnect, child: const Text('Conectar')),
        ],
      ),
    );
  }
}

class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.all(14),
      radius: 18,
      color: AppColors.cyan.withValues(alpha: 0.06),
      borderColor: AppColors.cyan.withValues(alpha: 0.22),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: AppColors.cyan,
            size: 19,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _WatchSheet extends StatefulWidget {
  const _WatchSheet({
    required this.movie,
    required this.service,
    required this.region,
    required this.accent,
  });

  final Movie movie;
  final MovieService service;
  final String region;
  final Color accent;

  @override
  State<_WatchSheet> createState() => _WatchSheetState();
}

class _WatchSheetState extends State<_WatchSheet> {
  late Future<MovieWatchOptions> _options = _load();

  Future<MovieWatchOptions> _load() {
    return widget.service.fetchWatchOptions(
      widget.movie,
      region: widget.region,
    );
  }

  void _retry() {
    setState(() => _options = _load());
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      minChildSize: 0.44,
      maxChildSize: 0.94,
      builder: (context, controller) {
        return ListView(
          controller: controller,
          padding: EdgeInsets.fromLTRB(
            22,
            14,
            22,
            30 + MediaQuery.viewPaddingOf(context).bottom,
          ),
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
            Eyebrow('Dónde verla', color: widget.accent),
            const SizedBox(height: 10),
            Text(
              widget.movie.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                InfoPill(
                  label: widget.movie.source.label,
                  icon: Icons.cloud_outlined,
                  color: widget.movie.source == MovieSource.tmdb
                      ? AppColors.mint
                      : AppColors.amber,
                ),
                InfoPill(
                  label: 'Región ${widget.region}',
                  icon: Icons.public_rounded,
                  color: AppColors.muted,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Tráilers y opciones legales. La reproducción se abre en la '
              'plataforma o el navegador, no dentro de la app.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            FutureBuilder<MovieWatchOptions>(
              future: _options,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LoadingPanel(
                    label: 'Buscando dónde verla…',
                    height: 210,
                  );
                }
                if (snapshot.hasError) {
                  final error = snapshot.error;
                  return ErrorPanel(
                    title: 'Sin opciones por ahora',
                    message: error is MovieApiException
                        ? error.message
                        : 'No pudimos consultar los enlaces de esta película.',
                    onRetry: _retry,
                  );
                }
                final options = snapshot.data;
                if (options == null) {
                  return const SizedBox.shrink();
                }
                return _WatchOptionsBody(
                  options: options,
                  movie: widget.movie,
                  region: widget.region,
                  accent: widget.accent,
                );
              },
            ),
            const SizedBox(height: 22),
            SurfacePanel(
              padding: const EdgeInsets.all(14),
              radius: 16,
              color: AppColors.surfaceHigh.withValues(alpha: 0.4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.verified_user_outlined,
                    size: 18,
                    color: AppColors.muted,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Esta app no transmite películas completas. Te llevamos a '
                      'tráilers y páginas oficiales para alquilar, comprar o '
                      'suscribirte de forma legal.',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(fontSize: 11.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _WatchOptionsBody extends StatelessWidget {
  const _WatchOptionsBody({
    required this.options,
    required this.movie,
    required this.region,
    required this.accent,
  });

  final MovieWatchOptions options;
  final Movie movie;
  final String region;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final pageUrl = options.watchPageUrl;
    final trailerUrl = options.trailerUrl;
    final pageLabel = movie.source == MovieSource.itunes
        ? 'Abrir ficha en Apple TV'
        : 'Ver plataformas en TMDB';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (trailerUrl != null)
          FilledButton.icon(
            onPressed: () => openExternalLink(
              context,
              trailerUrl,
              emptyMessage: 'No encontramos un tráiler para esta película.',
            ),
            icon: const Icon(Icons.smart_display_rounded, size: 21),
            label: const Text('Ver tráiler'),
          ),
        if (trailerUrl != null && pageUrl != null) const SizedBox(height: 10),
        if (pageUrl != null)
          OutlinedButton.icon(
            onPressed: () => openExternalLink(
              context,
              pageUrl,
              emptyMessage: 'La ficha de la película no está disponible.',
            ),
            icon: const Icon(Icons.open_in_new_rounded, size: 19),
            label: Text(pageLabel),
          ),
        if (options.groups.isNotEmpty) ...[
          const SizedBox(height: 26),
          SectionHeading(
            title: 'Dónde está disponible',
            subtitle: 'Región $region · Datos de JustWatch vía TMDB',
          ),
          const SizedBox(height: 14),
          for (final group in options.groups) ...[
            _ProviderGroupBlock(
              group: group,
              accent: accent,
              onTap: pageUrl == null
                  ? null
                  : () => openExternalLink(context, pageUrl),
            ),
            const SizedBox(height: 12),
          ],
        ],
        if (options.notice != null) ...[
          const SizedBox(height: 8),
          SurfacePanel(
            padding: const EdgeInsets.all(14),
            radius: 16,
            color: AppColors.cyan.withValues(alpha: 0.06),
            borderColor: AppColors.cyan.withValues(alpha: 0.22),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: AppColors.cyan,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    options.notice!,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(fontSize: 11.5),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (options.isEmpty) ...[
          const SizedBox(height: 12),
          Text(
            'No encontramos enlaces para esta película. Prueba con otra o '
            'cambia la región de tu dispositivo.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}

class _ProviderGroupBlock extends StatelessWidget {
  const _ProviderGroupBlock({
    required this.group,
    required this.accent,
    this.onTap,
  });

  final WatchProviderGroup group;
  final Color accent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(group.kind.icon, size: 15, color: accent),
            const SizedBox(width: 7),
            Text(
              group.kind.label,
              style: TextStyle(
                color: accent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final provider in group.providers)
              _ProviderChip(provider: provider, accent: accent, onTap: onTap),
          ],
        ),
      ],
    );
  }
}

class _ProviderChip extends StatelessWidget {
  const _ProviderChip({
    required this.provider,
    required this.accent,
    this.onTap,
  });

  final WatchProvider provider;
  final Color accent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.surfaceHigh,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ProviderLogo(url: provider.logoUrl, accent: accent),
              const SizedBox(width: 8),
              Text(
                provider.name,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderLogo extends StatelessWidget {
  const _ProviderLogo({required this.url, required this.accent});

  final String? url;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(
      Icons.play_circle_outline_rounded,
      size: 20,
      color: accent,
    );
    if (url == null || url!.isEmpty) return fallback;

    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: SizedBox(
        width: 22,
        height: 22,
        child: Image.network(
          url!,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => fallback,
          loadingBuilder: (context, child, progress) {
            return progress == null ? child : fallback;
          },
        ),
      ),
    );
  }
}

class _ApiKeyDialog extends StatefulWidget {
  const _ApiKeyDialog();

  @override
  State<_ApiKeyDialog> createState() => _ApiKeyDialogState();
}

class _ApiKeyDialogState extends State<_ApiKeyDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: TmdbConfig.apiKey ?? '',
  );
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final key = _controller.text.trim();
    if (key.isEmpty) {
      setState(() => _error = 'Pega tu API key o pulsa «Quitar».');
      return;
    }
    TmdbConfig.apiKey = key;
    Navigator.pop(context, true);
  }

  void _remove() {
    TmdbConfig.apiKey = null;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('API key de TMDB'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Es opcional. Sin clave, la app usa iTunes. Con una clave v3 '
              'accederás a tendencias, géneros y ratings de TMDB.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            SelectableText(
              'themoviedb.org → Ajustes → API → API Key (v3)',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.cyan, fontSize: 11),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              obscureText: true,
              enableSuggestions: false,
              autocorrect: false,
              onSubmitted: (_) => _save(),
              decoration: InputDecoration(
                labelText: 'API key',
                hintText: 'Pega aquí tu clave de TMDB',
                errorText: _error,
                prefixIcon: const Icon(Icons.key_rounded, size: 20),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'También puedes compilar con:\n'
              'flutter run --dart-define=TMDB_API_KEY=tu_clave',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10.5,
                color: AppColors.muted.withValues(alpha: 0.8),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (TmdbConfig.hasApiKey)
          TextButton(
            onPressed: _remove,
            child: const Text(
              'Quitar',
              style: TextStyle(color: AppColors.coral),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _save,
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 42),
            padding: const EdgeInsets.symmetric(horizontal: 18),
          ),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
