import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/screens/product_detail_screen.dart';
import 'package:flutter_machine_task/utils/badge_icon.dart';

import '../bloc/product/product_bloc.dart';
import '../bloc/product/product_event.dart';
import '../bloc/product/product_state.dart';

import '../bloc/cart/cart_bloc.dart';
import '../bloc/cart/cart_event.dart';
import '../bloc/cart/cart_state.dart';

import '../bloc/wishlist/wishlist_bloc.dart';
import '../bloc/wishlist/wishlist_event.dart';
import '../bloc/wishlist/wishlist_state.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final count = state.items.fold<int>(
                0,
                (sum, item) => sum + item.quantity,
              );

              return BadgeIcon(
                icon: Icons.shopping_cart,
                count: count,
                onTap: () => Navigator.pushNamed(context, '/cart'),
              );
            },
          ),

          BlocBuilder<WishlistBloc, WishlistState>(
            builder: (context, state) {
              return BadgeIcon(
                icon: Icons.favorite,
                count: state.items.length,
                onTap: () => Navigator.pushNamed(context, '/wishlist'),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                context.read<ProductBloc>().add(SearchProducts(value));
              },
            ),
          ),

          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ProductError) {
                  return Center(child: Text(state.message));
                }

                if (state is ProductLoaded) {
                  if (state.products.isEmpty) {
                    return const Center(child: Text('No products found'));
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                        ),
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final p = state.products[index];

                      return Card(
                        elevation: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: InkWell(
                                splashColor: Colors.grey.shade200,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ProductDetailScreen(product: p),
                                    ),
                                  );
                                },
                                child: Stack(
                                  children: [
                                    Center(
                                      child: Image.network(
                                        p.image,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    Positioned(
                                      top: 4,
                                      right: 4,
                                      child:
                                          BlocBuilder<
                                            WishlistBloc,
                                            WishlistState
                                          >(
                                            builder: (context, state) {
                                              final isWishlisted = state.items
                                                  .any(
                                                    (item) => item.id == p.id,
                                                  );

                                              return IconButton(
                                                icon: Icon(
                                                  isWishlisted
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: isWishlisted
                                                      ? Colors.black
                                                      : Colors.grey,
                                                ),
                                                onPressed: () {
                                                  context
                                                      .read<WishlistBloc>()
                                                      .add(ToggleWishlist(p));
                                                },
                                              );
                                            },
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                p.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Text(
                                '₹ ${p.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: BlocBuilder<CartBloc, CartState>(
                                builder: (context, state) {
                                  final isAdded = state.items.any(
                                    (item) => item.product.id == p.id,
                                  );

                                  return ElevatedButton(
                                    onPressed: isAdded
                                        ? null
                                        : () {
                                            context.read<CartBloc>().add(
                                              AddToCart(p),
                                            );
                                          },
                                    child: Text(
                                      isAdded ? 'Added to Cart' : 'Add to Cart',
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 8),
                          ],
                        ),
                      );
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
