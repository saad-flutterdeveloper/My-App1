import 'package:flutter/material.dart';
import '../cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;

  const CartItemWidget({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(item.image),
        ),
        title: Text(item.name),
        subtitle: Text('PKR ${item.price.toStringAsFixed(0)}'),
        trailing: Text('x${item.quantity}'),
      ),
    );
  }
}
