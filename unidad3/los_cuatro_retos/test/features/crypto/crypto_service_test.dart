import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:los_cuatro_retos/features/crypto/crypto_service.dart';

const _jsonHeaders = {'content-type': 'application/json; charset=utf-8'};

void main() {
  test('parsea los precios y el cambio de 24 h de CoinGecko', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'api.coingecko.com');
      expect(request.url.path, '/api/v3/simple/price');
      expect(request.url.queryParameters['ids'], 'bitcoin,ethereum,solana');
      expect(request.url.queryParameters['vs_currencies'], 'usd');
      return http.Response(
        jsonEncode({
          'bitcoin': {
            'usd': 68855,
            'usd_24h_change': -4.24,
            'last_updated_at': 1763040000,
          },
          'ethereum': {
            'usd': 1938.97,
            'usd_24h_change': 1.35,
            'last_updated_at': 1763040000,
          },
          'solana': {
            'usd': 79.98,
            'usd_24h_change': 2.1,
            'last_updated_at': 1763040000,
          },
        }),
        200,
        headers: _jsonHeaders,
      );
    });

    final service = CryptoService(client: client);
    final quotes = await service.fetchQuotes();

    expect(quotes, hasLength(3));
    expect(quotes[0].meta.symbol, 'BTC');
    expect(quotes[0].usdPrice, 68855);
    expect(quotes[0].usdChange24h, -4.24);
    expect(quotes[1].meta.symbol, 'ETH');
    expect(quotes[2].meta.symbol, 'SOL');
    expect(quotes[2].usdPrice, 79.98);
    expect(quotes[2].lastUpdated, isNotNull);
  });

  test('convierte el error 429 en un mensaje entendible', () async {
    final client = MockClient((_) async {
      return http.Response('Too many requests', 429);
    });
    final service = CryptoService(client: client);

    expect(
      service.fetchQuotes(),
      throwsA(
        isA<CryptoApiException>().having(
          (error) => error.message,
          'message',
          contains('limitó'),
        ),
      ),
    );
  });
}
