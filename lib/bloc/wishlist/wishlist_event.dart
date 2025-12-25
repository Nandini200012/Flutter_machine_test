import '../../models/product_model.dart';

abstract class WishlistEvent {}

class ToggleWishlist extends WishlistEvent {
  final Product product;
  ToggleWishlist(this.product);
}

class RemoveFromWishlist extends WishlistEvent {
  final int productId;
  RemoveFromWishlist(this.productId);
}
