import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../crypto/crypto_screen.dart';
import '../memes/memes_screen.dart';
import '../movies/movies_screen.dart';
import '../weather/weather_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<_Challenge> get _challenges => [
    _Challenge(
      number: '01',
      title: 'Cine según tu ánimo',
      description:
          'Elige cómo te sientes y descubre una película al azar, con póster y sinopsis.',
      api: 'TMDB · iTunes',
      icon: Icons.movie_filter_rounded,
      colors: const [AppColors.violet, Color(0xFF5D7DFF)],
      builder: (_) => const MoviesScreen(),
    ),
    _Challenge(
      number: '02',
      title: 'Meme de gato',
      description:
          'Escribe una frase y Cataas la dibuja sobre un gato aleatorio. Prueba los filtros.',
      api: 'Cataas',
      icon: Icons.pets_rounded,
      colors: const [AppColors.pink, Color(0xFFFF9A6B)],
      builder: (_) => const MemesScreen(),
    ),
    _Challenge(
      number: '03',
      title: 'Clima minimalista',
      description:
          'Busca tu ciudad y consulta el clima actual, por horas y para los próximos días.',
      api: 'Open-Meteo',
      icon: Icons.wb_sunny_rounded,
      colors: const [AppColors.cyan, Color(0xFF3D91FF)],
      builder: (_) => const WeatherScreen(),
    ),
    _Challenge(
      number: '04',
      title: 'Crypto en vivo',
      description:
          'Consulta BTC, ETH y SOL y calcula cuántas fracciones comprarías con tu monto en USD.',
      api: 'CoinGecko',
      icon: Icons.currency_bitcoin_rounded,
      colors: const [AppColors.amber, Color(0xFFFF8A4C)],
      builder: (_) => const CryptoScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width > 600 ? 54.0 : 40.0;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 36),
                children: [
                  const _TopBar(),
                  const SizedBox(height: 44),
                  const Eyebrow('Flutter · 4 APIs'),
                  const SizedBox(height: 16),
                  Text(
                    'Cuatro',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: titleSize,
                    ),
                  ),
                  GradientText(
                    'APIs.',
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: titleSize,
                    ),
                    colors: const [AppColors.violet, AppColors.pink, AppColors.cyan],
                  ),
                  const SizedBox(height: 14),
                  const SizedBox(height: 32),
                  for (var index = 0; index < _challenges.length; index++) ...[
                    _Reveal(
                      index: index,
                      child: _ChallengeCard(challenge: _challenges[index]),
                    ),
                    if (index != _challenges.length - 1)
                      const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 12),
                  const _FooterNote(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.violet, AppColors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: AppColors.violet.withValues(alpha: 0.35),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.grid_view_rounded, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CUATRO RETOS',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Flutter + APIs públicas',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: AppColors.muted, fontSize: 11.5),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        const InfoPill(
          label: '',
          icon: Icons.bolt_rounded,
          color: AppColors.mint,
        ),
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({required this.challenge});

  final _Challenge challenge;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              challenge.colors.first.withValues(alpha: 0.15),
              AppColors.surface.withValues(alpha: 0.94),
            ],
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: challenge.colors.first.withValues(alpha: 0.28),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: challenge.builder),
            );
          },
          child: Stack(
            children: [
              Positioned(
                top: 12,
                right: 20,
                child: Text(
                  challenge.number,
                  style: TextStyle(
                    fontSize: 54,
                    fontWeight: FontWeight.w900,
                    color: Colors.white.withValues(alpha: 0.045),
                    letterSpacing: -2,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GradientIcon(
                      icon: challenge.icon,
                      colors: challenge.colors,
                      size: 58,
                      iconSize: 28,
                      radius: 18,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            challenge.title,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 19,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            challenge.description,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.muted,
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 13),
                          Row(
                            children: [
                              InfoPill(
                                label: challenge.api,
                                icon: Icons.cloud_outlined,
                                color: challenge.colors.first,
                              ),
                              const Spacer(),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 19,
                                color: challenge.colors.first,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Reveal extends StatelessWidget {
  const _Reveal({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + index * 90),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _FooterNote extends StatelessWidget {
  const _FooterNote();

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      radius: 18,
      color: AppColors.surface.withValues(alpha: 0.5),
      child: Row(
        children: [
          const Icon(Icons.lock_open_rounded, color: AppColors.mint, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Todas las APIs funcionan sin API key.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _Challenge {
  const _Challenge({
    required this.number,
    required this.title,
    required this.description,
    required this.api,
    required this.icon,
    required this.colors,
    required this.builder,
  });

  final String number;
  final String title;
  final String description;
  final String api;
  final IconData icon;
  final List<Color> colors;
  final WidgetBuilder builder;
}
