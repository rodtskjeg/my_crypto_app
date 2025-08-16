part of 'crypto_single_bloc.dart';

abstract class CryptoSingleEvent extends Equatable {}

class LoadCryptoSingleEvent extends CryptoSingleEvent {
  LoadCryptoSingleEvent({this.completer, required this.coin});
  final Completer? completer;
  final CryptoCoin? coin;
  @override
  List<Object?> get props => [completer, coin];
}
