import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'meme_service.dart';

class MemesScreen extends StatefulWidget {
  const MemesScreen({super.key});

  @override
  State<MemesScreen> createState() => _MemesScreenState();
}

class _MemesScreenState extends State<MemesScreen> {
  final TextEditingController _textController = TextEditingController(
    text: '',
  );

  MemeFilter _filter = memeFilters.first;
  late String _url;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _url = buildCataasUrl(
      text: _textController.text,
      cacheBuster: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _generate({bool unfocus = true}) {
    if (unfocus) FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _request++;
      _url = buildCataasUrl(
        text: _textController.text,
        filter: _filter.apiValue,
        cacheBuster:
            DateTime.now().millisecondsSinceEpoch + _request,
      );
    });
  }

  Future<void> _copyUrl() async {
    await Clipboard.setData(ClipboardData(text: _url));
    if (mounted) {
      showAppSnackBar(
        context,
        'Enlace copiado al portapapeles',
        icon: Icons.copy_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        accent: AppColors.pink,
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text('Reto 02 · Memes'),
                actions: [
                  IconButton(
                    tooltip: 'Copiar URL de la imagen',
                    onPressed: _copyUrl,
                    icon: const Icon(Icons.link_rounded),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(22, 4, 22, 36),
                      children: [
                        const Eyebrow('Reto 02 · CATAAS', color: AppColors.pink),
                        const SizedBox(height: 12),
                        Text(
                          'Un gato.\nTu frase.',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            height: 1.02,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Escribe algo ocurrente y Cataas lo dibujará sobre '
                          'un gato aleatorio. Cada petición es un gato nuevo.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 22),
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: _MemePreview(
                              url: _url,
                              filter: _filter,
                              onRetry: _generate,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SurfacePanel(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: _textController,
                                textInputAction: TextInputAction.done,
                                maxLength: 60,
                                onSubmitted: (_) => _generate(),
                                decoration: const InputDecoration(
                                  labelText: 'La frase del meme',
                                  hintText: '',
                                  counterText: '',
                                  prefixIcon: Icon(
                                    Icons.chat_bubble_outline_rounded,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  const Text(
                                    'FILTRO',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.4,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    _filter.label,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.pink.withValues(alpha: 0.9),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final filter in memeFilters)
                                    _FilterChip(
                                      filter: filter,
                                      selected: filter == _filter,
                                      onTap: () {
                                        setState(() => _filter = filter);
                                        _generate(unfocus: false);
                                      },
                                    ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  onPressed: _generate,
                                  icon: const Icon(Icons.auto_awesome_rounded, size: 19),
                                  label: const Text('Generar otro meme'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        _UrlInspector(url: _url, onCopy: _copyUrl),
                        const SizedBox(height: 14),
                        SurfacePanel(
                          padding: const EdgeInsets.all(15),
                          radius: 18,
                          color: AppColors.surface.withValues(alpha: 0.55),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.lightbulb_outline_rounded,
                                color: AppColors.amber,
                                size: 19,
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  'La frase y el filtro viajan en la URL. '
                                  'Cambiar cualquiera de los dos cambia la '
                                  'imagen que devuelve la API.',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 11.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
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
}

class _MemePreview extends StatelessWidget {
  const _MemePreview({
    required this.url,
    required this.filter,
    required this.onRetry,
  });

  final String url;
  final MemeFilter filter;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.pink.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(
            color: AppColors.pink.withValues(alpha: 0.12),
            blurRadius: 34,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(
                color: AppColors.surfaceHigh,
                child: Image.network(
                  url,
                  key: ValueKey(url),
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const _CatLoading();
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return _CatError(onRetry: onRetry);
                  },
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                right: 14,
                child: Row(
                  children: [
                    const InfoPill(
                      label: 'CATAAS · EN VIVO',
                      icon: Icons.pets_rounded,
                      color: Colors.white,
                    ),
                    const Spacer(),
                    if (filter.apiValue != null)
                      InfoPill(label: filter.label, color: AppColors.pink),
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

class _CatLoading extends StatelessWidget {
  const _CatLoading();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.pink.withValues(alpha: 0.2),
            AppColors.surfaceHigh,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: AppColors.pink,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'El gato está posando…',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CatError extends StatelessWidget {
  const _CatError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceHigh,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.pets_rounded,
                color: AppColors.muted,
                size: 38,
              ),
              const SizedBox(height: 12),
              Text(
                'El gato se escapó',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                'Cataas puede tardar un momento. Prueba otra vez.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.tonalIcon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: const Text('Buscar otro gato'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.filter,
    required this.selected,
    required this.onTap,
  });

  final MemeFilter filter;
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
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.pink.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(
              color: selected
                  ? AppColors.pink.withValues(alpha: 0.6)
                  : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                filter.icon,
                size: 15,
                color: selected ? AppColors.pink : AppColors.muted,
              ),
              const SizedBox(width: 6),
              Text(
                filter.label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.text : AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UrlInspector extends StatelessWidget {
  const _UrlInspector({required this.url, required this.onCopy});

  final String url;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          iconColor: AppColors.pink,
          collapsedIconColor: AppColors.muted,
          leading: const Icon(
            Icons.code_rounded,
            color: AppColors.pink,
            size: 19,
          ),
          title: const Text(
            'Ver URL generada',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          subtitle: const Text(
            'Así se construye la petición a la API',
            style: TextStyle(fontSize: 11, color: AppColors.muted),
          ),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: SelectableText(
                url,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10.5,
                  height: 1.5,
                  color: AppColors.cyan,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onCopy,
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copiar URL'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
