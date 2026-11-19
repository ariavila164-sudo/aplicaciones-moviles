import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'crypto_models.dart';
import 'crypto_service.dart';

class CryptoScreen extends StatefulWidget {
  const CryptoScreen({super.key, this.service});

  final CryptoService? service;

  @override
  State<CryptoScreen> createState() => _CryptoScreenState();
}

class _CryptoScreenState extends State<CryptoScreen> {
  late final CryptoService _service = widget.service ?? CryptoService();
  final TextEditingController _amountController = TextEditingController(
    text: '100',
  );

  List<CryptoQuote>? _quotes;
  bool _loading = true;
  String? _error;
  DateTime? _fetchedAt;
  int _requestId = 0;

  double? get _amount => parseUsdAmount(_amountController.text);

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadQuotes() async {
    final requestId = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final quotes = await _service.fetchQuotes();
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _quotes = quotes;
        _loading = false;
        _fetchedAt = DateTime.now();
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      final message = error is CryptoApiException
          ? error.message
          : 'No pudimos consultar CoinGecko. Revisa tu conexión.';
      setState(() {
        _loading = false;
        _error = message;
      });
      if (_quotes != null) {
        showAppSnackBar(context, message, icon: Icons.cloud_off_rounded);
      }
    }
  }

  void _setAmount(String value) {
    _amountController.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        accent: AppColors.amber,
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text('Reto 04 · Crypto'),
                actions: [
                  IconButton(
                    tooltip: 'Actualizar precios',
                    onPressed: _loading ? null : _loadQuotes,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: RefreshIndicator(
                      onRefresh: _loadQuotes,
                      edgeOffset: 8,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(22, 4, 22, 36),
                        children: [
                          const Eyebrow(
                            'Reto 04 · COINGECKO',
                            color: AppColors.amber,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Tu dinero,\nen tiempo real.',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              height: 1.02,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Consulta BTC, ETH y SOL, y calcula cuántas '
                            'fracciones comprarías con tu monto en dólares.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 20),
                          _AmountPanel(
                            controller: _amountController,
                            amount: _amount,
                            onChanged: (_) => setState(() {}),
                            onPreset: _setAmount,
                          ),
                          const SizedBox(height: 22),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 280),
                            child: _buildMarket(context),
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

  Widget _buildMarket(BuildContext context) {
    final quotes = _quotes;

    if (quotes == null) {
      if (_error != null) {
        return ErrorPanel(
          key: const ValueKey('crypto-error'),
          title: 'El mercado está en pausa',
          message: _error!,
          onRetry: _loadQuotes,
        );
      }
      return const LoadingPanel(
        key: ValueKey('crypto-loading'),
        label: 'Consultando precios en CoinGecko…',
        height: 320,
      );
    }

    return Column(
      key: ValueKey('crypto-${_fetchedAt?.millisecondsSinceEpoch}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _LiveDot(active: !_loading),
            const SizedBox(width: 8),
            Text(
              _loading ? 'Actualizando…' : 'Precios en vivo',
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            Text(
              _fetchedAt == null
                  ? ''
                  : 'Actualizado ${relativeTime(_fetchedAt!)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 11,
              ),
            ),
          ],
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: LinearProgressIndicator(
              minHeight: 2,
              backgroundColor: AppColors.surfaceHigh,
            ),
          ),
        const SizedBox(height: 14),
        for (var index = 0; index < quotes.length; index++) ...[
          _CryptoCard(quote: quotes[index], amount: _amount),
          if (index != quotes.length - 1) const SizedBox(height: 12),
        ],
        const SizedBox(height: 18),
        SurfacePanel(
          padding: const EdgeInsets.all(15),
          radius: 18,
          color: AppColors.surface.withValues(alpha: 0.55),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info_outline_rounded,
                color: AppColors.amber,
                size: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Precios de referencia obtenidos de la API pública de '
                  'CoinGecko. No ejecuta compras ni es asesoría financiera.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Align(
          alignment: Alignment.centerLeft,
          child: InfoPill(
            label: 'API pública · sin clave',
            icon: Icons.lock_open_rounded,
            color: AppColors.mint,
          ),
        ),
      ],
    );
  }
}

class _AmountPanel extends StatelessWidget {
  const _AmountPanel({
    required this.controller,
    required this.amount,
    required this.onChanged,
    required this.onPreset,
  });

  final TextEditingController controller;
  final double? amount;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onPreset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.amber.withValues(alpha: 0.14),
            AppColors.surface,
          ],
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.amber.withValues(alpha: 0.27)),
        boxShadow: [
          BoxShadow(
            color: AppColors.amber.withValues(alpha: 0.06),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'MONTO EN USD',
                style: TextStyle(
                  color: AppColors.amber,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const Spacer(),
              const InfoPill(
                label: 'CoinGecko',
                icon: Icons.cloud_outlined,
                color: AppColors.mint,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '\$',
                style: TextStyle(
                  color: AppColors.amber.withValues(alpha: 0.85),
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    LengthLimitingTextInputFormatter(14),
                  ],
                  onChanged: onChanged,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                    height: 1.1,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    filled: false,
                    hintText: '100',
                    hintStyle: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: AppColors.border,
                    ),
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: AppColors.amber.withValues(alpha: 0.16), height: 1),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in const ['10', '50', '100', '500'])
                _PresetChip(
                  label: '\$$preset',
                  selected: controller.text == preset,
                  onTap: () => onPreset(preset),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            amount == null
                ? 'Ingresa un monto mayor a 0 para ver la conversión.'
                : 'Conversión calculada con el precio más reciente.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 11,
              color: amount == null && controller.text.isNotEmpty
                  ? AppColors.coral
                  : AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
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
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.amber.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(
              color: selected
                  ? AppColors.amber.withValues(alpha: 0.55)
                  : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.amber : AppColors.muted,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _CryptoCard extends StatelessWidget {
  const _CryptoCard({required this.quote, required this.amount});

  final CryptoQuote quote;
  final double? amount;

  @override
  Widget build(BuildContext context) {
    final positive = quote.usdChange24h >= 0;
    final changeColor = positive ? AppColors.mint : AppColors.coral;
    final fraction = amount == null ? null : amount! / quote.usdPrice;

    return SurfacePanel(
      padding: const EdgeInsets.all(18),
      borderColor: quote.meta.color.withValues(alpha: 0.24),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: quote.meta.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  quote.meta.icon,
                  color: quote.meta.color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quote.meta.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      quote.meta.symbol,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatCryptoPrice(quote.usdPrice),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 5),
                  InfoPill(
                    label: formatPercent(quote.usdChange24h),
                    icon: positive
                        ? Icons.trending_up_rounded
                        : Icons.trending_down_rounded,
                    color: changeColor,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 13),
            decoration: BoxDecoration(
              color: quote.meta.color.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: quote.meta.color.withValues(alpha: 0.14),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amount == null
                      ? 'Con tu monto comprarías'
                      : 'Con ${formatUsd(amount!)} comprarías',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    text: fraction == null ? '—' : formatFraction(fraction),
                    children: [
                      TextSpan(
                        text: ' ${quote.meta.symbol}',
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  style: TextStyle(
                    color: quote.meta.color,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveDot extends StatelessWidget {
  const _LiveDot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: active ? AppColors.mint : AppColors.amber,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: (active ? AppColors.mint : AppColors.amber)
                .withValues(alpha: 0.5),
            blurRadius: 7,
          ),
        ],
      ),
    );
  }
}
