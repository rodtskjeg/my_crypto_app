import 'package:my_crypto/repositories/crypto_coins/crypto_coins.dart';

abstract class AbstractCoinsRepository {
   Future<List<CryptoCoin>> getCoinsList();
}