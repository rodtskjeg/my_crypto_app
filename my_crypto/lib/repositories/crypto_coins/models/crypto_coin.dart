import 'package:equatable/equatable.dart';

class CryptoCoin extends Equatable {
  final String name;
  final double priceInUSD;
  final double priceInEUR;
  final String imageUrl;
  final String? highestPrice24USD;
  final String? highestPrice24EUR;

  const CryptoCoin({
    required this.name,
    required this.priceInUSD,
    required this.priceInEUR,
    required this.imageUrl,
    required this.highestPrice24USD,
    required this.highestPrice24EUR,
  });

  @override
  List<Object?> get props => [name, priceInUSD, priceInEUR, imageUrl, highestPrice24USD, highestPrice24EUR];
}