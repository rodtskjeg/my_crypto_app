import 'package:flutter/material.dart';
import 'package:my_crypto/features/crypto_single/crypto_single.dart';
import 'package:my_crypto/features/crypto_list/crypto_single.dart';
import 'package:my_crypto/repositories/crypto_coins/models/crypto_coin.dart';

final routes = {
  '/': (context) => const CryptoListScreen(title: 'MY CRYPTO APP'),
  '/singleCoin': (context) {
    final coin = ModalRoute.of(context)!.settings.arguments as CryptoCoin;
    return CryptoSingleScreen(coin: coin);
  },
};
