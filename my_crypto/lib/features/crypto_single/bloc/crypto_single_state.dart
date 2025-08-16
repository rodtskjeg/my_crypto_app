part of 'crypto_single_bloc.dart';

abstract class CryptoSingleState extends Equatable {}

class CryptoSingleInitial extends CryptoSingleState {
  @override
  List<Object?> get props => [];
}

class CryptoSingleLoading extends CryptoSingleState {
  @override
  List<Object?> get props => [];
}

class CryptoSingleLoaded extends CryptoSingleState {
  CryptoSingleLoaded({required this.coin});
  final CryptoCoin coin;
  @override
  List<Object?> get props => [coin];
}

class CryptoSingleError extends CryptoSingleState {
  CryptoSingleError({required this.exception});
  final Object? exception;
  @override
  List<Object?> get props => [exception];
}
