import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:my_crypto/features/crypto_list/bloc/crypto_list_bloc.dart';
import 'package:my_crypto/features/crypto_list/widgets/widgets.dart';
import 'package:my_crypto/repositories/crypto_coins/crypto_coins.dart';
import 'package:my_crypto/theme/theme.dart';
import 'package:talker_flutter/talker_flutter.dart';

class CryptoListScreen extends StatefulWidget {
  const CryptoListScreen({super.key, required this.title});

  final String title;

  @override
  State<CryptoListScreen> createState() => _MyCryptoListScreenState();
}

class _MyCryptoListScreenState extends State<CryptoListScreen> {
  final _cryptoListBloc = CryptoListBloc(GetIt.I<AbstractCoinsRepository>());

  // Load the list of crypto coins when the screen is initialized
  @override
  void initState() {
    _cryptoListBloc.add(LoadCryptoListEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TalkerScreen(talker: GetIt.I<Talker>()),
                ),
              );
            },
            icon: Icon(Icons.settings, color: AppTheme.textPrimary),
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          final completer = Completer();
          _cryptoListBloc.add(LoadCryptoListEvent(completer: completer));
          return completer.future;
        },
        child: BlocBuilder<CryptoListBloc, CryptoListState>(
          bloc: _cryptoListBloc,
          builder: (context, state) {
            if (state is CryptoListLoaded) {
              return ListView.separated(
                itemCount: state.coinsList.length,
                separatorBuilder: (context, index) => Divider(),

                itemBuilder: (context, index) {
                  final coin = state.coinsList[index];

                  return CryptoCoinTile(coin: coin);
                },
              );
            } else if (state is CryptoListError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'Error: Something went wrong while fetching the crypto coins list.',
                      style: TextStyle(
                        color: AppTheme.secondaryOrange,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.refresh, color: AppTheme.secondaryOrange),
                        SizedBox(width: 8),
                        Text(
                          'Retry',
                          style: TextStyle(color: AppTheme.secondaryOrange),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
