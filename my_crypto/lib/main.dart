import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:my_crypto/crypto_coins_list_app.dart';
import 'package:my_crypto/firebase_options.dart';
import 'package:my_crypto/repositories/crypto_coins/crypto_coins.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      final talker = TalkerFlutter.init();
      GetIt.I.registerSingleton<Talker>(talker);
      GetIt.I<Talker>().debug('Talker initialized');

      final app = await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      talker.info(app.options.projectId);

      final dio = Dio();
      dio.interceptors.add(
        TalkerDioLogger(
          talker: talker,
          settings: const TalkerDioLoggerSettings(printResponseData: false),
        ),
      );

      Bloc.observer = TalkerBlocObserver(
        talker: talker,
        settings: TalkerBlocLoggerSettings(
          printEventFullData: false,
          printStateFullData: false,
        ),
      );

      GetIt.I.registerLazySingleton<AbstractCoinsRepository>(
        () => CryptoCoinsRepository(dio: dio),
      );

      FlutterError.onError = (FlutterErrorDetails details) {
        GetIt.I<Talker>().handle(details.exception, details.stack);
      };

      runApp(const CryptoCoinsListApp());
    },
    (e, st) {
      GetIt.I<Talker>().handle(e, st);
    },
  );
}
