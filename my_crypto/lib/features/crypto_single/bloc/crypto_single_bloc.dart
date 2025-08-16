import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_crypto/repositories/crypto_coins/abstract_coins_repository.dart';
import 'package:my_crypto/repositories/crypto_coins/models/crypto_coin.dart';

part 'crypto_single_event.dart';
part 'crypto_single_state.dart';

class CryptoSingleBloc extends Bloc<CryptoSingleEvent, CryptoSingleState> {
  CryptoSingleBloc(this.coinsRepository) : super(CryptoSingleInitial()) {
    on<LoadCryptoSingleEvent>((event, emit) async {
      try {
        if (state is! CryptoSingleLoaded) {
          emit(CryptoSingleLoading());
        }
        
        emit(CryptoSingleLoaded(coin: event.coin!));
      } catch (e) {
        emit(CryptoSingleError(exception: e));
      } finally {
        event.completer?.complete();
      }
    });
  }

  final AbstractCoinsRepository coinsRepository;
}
