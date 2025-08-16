import 'package:dio/dio.dart';
import 'package:my_crypto/repositories/crypto_coins/crypto_coins.dart';

class CryptoCoinsRepository implements AbstractCoinsRepository {
  CryptoCoinsRepository({required this.dio});
  final Dio dio;

  @override
  Future<List<CryptoCoin>> getCoinsList() async {
    final response = await dio.get(
      // ← Use the injected dio instance
      'https://min-api.cryptocompare.com/data/pricemultifull?fsyms=BTC,ETH,DOGE,AID,QMALL,TRUMP,SOL&tsyms=USD,EUR',
    );

    final data = response.data as Map<String, dynamic>;
    final dataRaw = data['RAW'] as Map<String, dynamic>;
    final cryptoCoinsList = dataRaw.entries.map((e) {
      final usdData =
          (e.value as Map<String, dynamic>)['USD'] as Map<String, dynamic>;
      final eurData =
          (e.value as Map<String, dynamic>)['EUR'] as Map<String, dynamic>;
      final imageUrl = (usdData['IMAGEURL'] as String?) ?? '';
      final priceInUSD = usdData['PRICE'] as double;
      final priceInEUR = eurData['PRICE'] as double;
      final highestPrice24USD = usdData['HIGH24HOUR']?.toString() ?? '0.0';
      final highestPrice24EUR = eurData['HIGH24HOUR']?.toString() ?? '0.0';
      return CryptoCoin(
        name: e.key,
        priceInUSD: priceInUSD,
        priceInEUR: priceInEUR,
        highestPrice24USD: highestPrice24USD,
        highestPrice24EUR: highestPrice24EUR,
        imageUrl: 'https://cryptocompare.com$imageUrl',
      );
    }).toList();
    return cryptoCoinsList;
  }
}
