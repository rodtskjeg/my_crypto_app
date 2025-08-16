import 'package:flutter/material.dart';
import 'package:my_crypto/repositories/crypto_coins/models/crypto_coin.dart';
import 'package:my_crypto/theme/theme.dart';

class CryptoCoinTile extends StatelessWidget {
  const CryptoCoinTile({super.key, required this.coin});

  final CryptoCoin coin;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(coin.imageUrl),

      title: Text(coin.name, style: Theme.of(context).textTheme.bodyLarge),
      subtitle: Row(
        children: [
          Text(
            '\$${coin.priceInUSD.toStringAsFixed(2)}',
            style: TextStyle(color: AppTheme.cryptoGreen),
          ),

          SizedBox(width: 8),
          Text('€${coin.priceInEUR.toStringAsFixed(2)}'),
        ],
      ),

      trailing: Icon(Icons.chevron_right),
      onTap: () {
        Navigator.of(context).pushNamed('/singleCoin', arguments: coin);
      },
    );
  }
}
