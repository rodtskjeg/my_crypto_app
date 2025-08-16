import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:my_crypto/repositories/crypto_coins/crypto_coins.dart';
import 'package:my_crypto/theme/theme.dart';
import 'package:my_crypto/features/crypto_single/bloc/crypto_single_bloc.dart';

class CryptoSingleScreen extends StatefulWidget {
  final CryptoCoin coin;
  const CryptoSingleScreen({super.key, required this.coin});
  @override
  State<CryptoSingleScreen> createState() => _CryptoSingleScreenState();
}

class _CryptoSingleScreenState extends State<CryptoSingleScreen> {
  final _cryptoSingleBloc = CryptoSingleBloc(
    GetIt.I<AbstractCoinsRepository>(),
  );

  @override
  void initState() {
    super.initState();
    // Use widget.coin (passed from constructor) instead of extracting from arguments
    _cryptoSingleBloc.add(LoadCryptoSingleEvent(coin: widget.coin));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cryptoSingleBloc,
      child: Scaffold(
        backgroundColor: AppTheme.darkBackground,
        appBar: AppBar(
          backgroundColor: AppTheme.darkBackground,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: BlocBuilder<CryptoSingleBloc, CryptoSingleState>(
          bloc: _cryptoSingleBloc,
          builder: (context, state) {
            if (state is CryptoSingleLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Coin Image Section
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.cryptoGreen.withOpacity(0.2),
                            AppTheme.secondaryOrange.withOpacity(0.2),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.cryptoGreen.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: ClipOval(
                          child: Image.network(
                            widget.coin.imageUrl,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppTheme.cryptoGreen.withOpacity(0.3),
                                ),
                                child: Icon(
                                  Icons.currency_bitcoin,
                                  size: 40,
                                  color: AppTheme.cryptoGreen,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                width: 80,
                                height: 80,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: AppTheme.cryptoGreen,
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 24),

                    // Coin Name
                    Text(
                      widget.coin.name,
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 32),

                    // Price Cards
                    Row(
                      children: [
                        // USD Price Card
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppTheme.cryptoGreen.withOpacity(0.3),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.attach_money,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'USD Price',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        '\$${widget.coin.priceInUSD.toStringAsFixed(2)}',
                                        style: TextStyle(
                                          color: AppTheme.cryptoGreen,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.euro,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'EUR Price',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        '€${widget.coin.priceInEUR.toStringAsFixed(2)}',
                                        style: TextStyle(
                                          color: AppTheme.primaryYellow,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 32),

                    // Additional Info Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.cryptoGreen.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppTheme.cryptoGreen,
                                size: 24,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Coin Information',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          _buildInfoRow('Name', widget.coin.name),
                          _buildInfoRow(
                            'USD Price',
                            '\$${widget.coin.priceInUSD.toStringAsFixed(2)}',
                          ),
                          _buildInfoRow(
                            'EUR Price',
                            '€${widget.coin.priceInEUR.toStringAsFixed(2)}',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is CryptoSingleError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 64),
                    SizedBox(height: 16),
                    Text(
                      'Error loading coin data',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: AppTheme.cryptoGreen,
                    strokeWidth: 3,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Loading...',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.white70, fontSize: 16)),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
