import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/utils/alertbox.dart';
import 'package:flutter_machine_task/utils/qty_button.dart';
import 'package:flutter_machine_task/utils/smackbar.dart';

import '../bloc/cart/cart_bloc.dart';
import '../bloc/cart/cart_event.dart';
import '../bloc/cart/cart_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return const Center(
              child: Text(
                'Cart is empty',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: state.items.length,
                  itemBuilder: (context, i) {
                    final item = state.items[i];

                    return Card(
                      elevation: 1,
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                item.product.image,
                                width: 48,
                                height: 48,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.product.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    '₹ ${item.product.price}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Row(
                              children: [
                                QtyBtn(
                                  icon: Icons.remove,
                                  onTap: () {
                                    if (item.quantity == 1) {
                                      showConfirmDialog(
                                        context: context,
                                        title: 'Remove Item',
                                        message: 'Remove this item from cart?',
                                        onConfirm: () {
                                          context.read<CartBloc>().add(
                                            RemoveFromCart(item.product.id),
                                          );
                                          showSnack(context, 'Item removed');
                                        },
                                      );
                                    } else {
                                      context.read<CartBloc>().add(
                                        ChangeQuantity(item.product.id, false),
                                      );
                                    }
                                  },
                                ),

                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: Text(
                                    item.quantity.toString(),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                QtyBtn(
                                  icon: Icons.add,
                                  onTap: () {
                                    context.read<CartBloc>().add(
                                      ChangeQuantity(item.product.id, true),
                                    );
                                  },
                                ),

                                const SizedBox(width: 4),

                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    showConfirmDialog(
                                      context: context,
                                      title: 'Remove Item',
                                      message: 'Remove this item from cart?',
                                      onConfirm: () {
                                        context.read<CartBloc>().add(
                                          RemoveFromCart(item.product.id),
                                        );
                                        showSnack(context, 'Item removed');
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '₹ ${state.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
