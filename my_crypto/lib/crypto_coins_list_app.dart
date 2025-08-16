import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:my_crypto/router/router.dart';
import 'package:my_crypto/theme/theme.dart';
import 'package:talker_flutter/talker_flutter.dart';

class CryptoCoinsListApp extends StatelessWidget {
  const CryptoCoinsListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Crypto',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      routes: routes,
      navigatorObservers: [TalkerRouteObserver(GetIt.I<Talker>())],
    );
  }
}
