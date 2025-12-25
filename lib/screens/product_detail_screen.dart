import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/utils/alertbox.dart';
import 'package:flutter_machine_task/utils/smackbar.dart';

import '../models/product_model.dart';
import '../bloc/cart/cart_bloc.dart';
import '../bloc/cart/cart_event.dart';
import '../bloc/cart/cart_state.dart';
import '../bloc/wishlist/wishlist_bloc.dart';
import '../bloc/wishlist/wishlist_event.dart';
import '../bloc/wishlist/wishlist_state.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                product.image,
                height: 220,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              product.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            Text(
              product.description,
              style: const TextStyle(color: Colors.black87),
            ),

            const SizedBox(height: 12),

            Text(
              '₹${product.price}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      final isAdded = state.items.any(
                        (item) => item.product.id == product.id,
                      );

                      return ElevatedButton(
                        onPressed: isAdded
                            ? null
                            : () {
                                context.read<CartBloc>().add(
                                  AddToCart(product),
                                );

                                showSnack(context, 'Added to cart');
                              },
                        child: Text(isAdded ? 'Added to Cart' : 'Add to Cart'),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 12),

                BlocBuilder<WishlistBloc, WishlistState>(
                  builder: (context, state) {
                    final isWishlisted = state.items.any(
                      (p) => p.id == product.id,
                    );

                    return IconButton(
                      iconSize: 28,
                      icon: Icon(
                        isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: isWishlisted ? Colors.black : Colors.grey,
                      ),
                      onPressed: () {
                        if (isWishlisted) {
                          showConfirmDialog(
                            context: context,
                            title: 'Remove from Wishlist',
                            message:
                                'Do you want to remove this item from wishlist?',
                            onConfirm: () {
                              context.read<WishlistBloc>().add(
                                RemoveFromWishlist(product.id),
                              );

                              showSnack(context, 'Removed from wishlist');
                            },
                          );
                        } else {
                          context.read<WishlistBloc>().add(
                            ToggleWishlist(product),
                          );

                          showSnack(context, 'Added to wishlist');
                        }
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
  }
}
