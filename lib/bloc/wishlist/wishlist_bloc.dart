import 'package:flutter_bloc/flutter_bloc.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistState([])) {
    on<ToggleWishlist>((event, emit) {
      final list = List.of(state.items);

      final index = list.indexWhere((p) => p.id == event.product.id);

      if (index >= 0) {
        list.removeAt(index);
      } else {
        list.add(event.product);
      }

      emit(WishlistState(list));
    });

    on<RemoveFromWishlist>((event, emit) {
      emit(
        WishlistState(
          state.items.where((p) => p.id != event.productId).toList(),
        ),
      );
    });
  }
}
