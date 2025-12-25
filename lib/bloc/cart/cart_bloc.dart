import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/models/cart_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) {
    on<AddToCart>((e, emit) {
      final list = List<CartItem>.from(state.items);
      final index = list.indexWhere((i) => i.product.id == e.product.id);

      if (index >= 0) {
        list[index].quantity++;
      } else {
        list.add(CartItem(product: e.product));
      }
      emit(CartState(list));
    });

    on<RemoveFromCart>((e, emit) {
      emit(
        CartState(
          state.items.where((i) => i.product.id != e.productId).toList(),
        ),
      );
    });

    on<ChangeQuantity>((e, emit) {
      final list = List<CartItem>.from(state.items);
      final index = list.indexWhere((i) => i.product.id == e.productId);
      if (index >= 0) {
        e.increase ? list[index].quantity++ : list[index].quantity--;
        if (list[index].quantity == 0) list.removeAt(index);
      }
      emit(CartState(list));
    });
  }
}
