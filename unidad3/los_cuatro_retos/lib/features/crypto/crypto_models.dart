import 'package:flutter/material.dart';

class CryptoMeta {
  const CryptoMeta({
    required this.id,
    required this.symbol,
    required this.name,
    required this.icon,
    required this.color,
  });

  final String id;
  final String symbol;
  final String name;
  final IconData icon;
  final Color color;
}

const cryptoCatalog = <CryptoMeta>[
  CryptoMeta(
    id: 'bitcoin',
    symbol: 'BTC',
    name: 'Bitcoin',
    icon: Icons.currency_bitcoin_rounded,
    color: Color(0xFFF7931A),
  ),
  CryptoMeta(
    id: 'ethereum',
    symbol: 'ETH',
    name: 'Ethereum',
    icon: Icons.diamond_rounded,
    color: Color(0xFF8A92B2),
  ),
  CryptoMeta(
    id: 'solana',
    symbol: 'SOL',
    name: 'Solana',
    icon: Icons.bolt_rounded,
    color: Color(0xFF14F195),
  ),
];

class CryptoQuote {
  const CryptoQuote({
    required this.meta,
    required this.usdPrice,
    required this.usdChange24h,
    this.lastUpdated,
  });

  final CryptoMeta meta;
  final double usdPrice;
  final double usdChange24h;
  final DateTime? lastUpdated;
}
