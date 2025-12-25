import 'package:flutter_machine_task/models/cart_model.dart';

class CartState {
  final List<CartItem> items;
  CartState(this.items);

  double get total =>
      items.fold(0, (sum, i) => sum + i.product.price * i.quantity);
}
