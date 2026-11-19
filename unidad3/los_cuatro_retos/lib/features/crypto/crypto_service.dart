import 'dart:convert';

import 'package:http/http.dart' as http;

import 'crypto_models.dart';

class CryptoApiException implements Exception {
  const CryptoApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class CryptoService {
  CryptoService({
    http.Client? client,
    this.timeout = const Duration(seconds: 16),
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;

  Future<List<CryptoQuote>> fetchQuotes() async {
    final uri = Uri.https('api.coingecko.com', '/api/v3/simple/price', {
      'ids': cryptoCatalog.map((coin) => coin.id).join(','),
      'vs_currencies': 'usd',
      'include_24hr_change': 'true',
      'include_last_updated_at': 'true',
    });

    final response = await _client.get(uri).timeout(timeout);
    if (response.statusCode == 429) {
      throw const CryptoApiException(
        'CoinGecko limitó las solicitudes. Espera unos segundos y vuelve a intentar.',
      );
    }
    if (response.statusCode != 200) {
      throw CryptoApiException(
        'CoinGecko respondió ${response.statusCode}. Inténtalo de nuevo.',
      );
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const CryptoApiException(
        'CoinGecko devolvió una respuesta inesperada.',
      );
    }

    final quotes = <CryptoQuote>[];
    for (final coin in cryptoCatalog) {
      final raw = body[coin.id];
      if (raw is! Map<String, dynamic>) continue;
      final price = (raw['usd'] as num?)?.toDouble();
      if (price == null || price <= 0) continue;
      final change = (raw['usd_24h_change'] as num?)?.toDouble() ?? 0;
      final lastUpdated = (raw['last_updated_at'] as num?)?.toInt();

      quotes.add(
        CryptoQuote(
          meta: coin,
          usdPrice: price,
          usdChange24h: change,
          lastUpdated: lastUpdated == null
              ? null
              : DateTime.fromMillisecondsSinceEpoch(lastUpdated * 1000),
        ),
      );
    }

    if (quotes.isEmpty) {
      throw const CryptoApiException('No recibimos precios de CoinGecko.');
    }
    return quotes;
  }
}
