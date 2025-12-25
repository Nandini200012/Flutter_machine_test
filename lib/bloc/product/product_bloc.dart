// ignore_for_file: unnecessary_cast

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/models/product_model.dart';
import '../../core/api/api_service.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiService api;
  List<Product> allProducts = [];

  ProductBloc(this.api) : super(ProductLoading()) {
    on<FetchProducts>((e, emit) async {
      emit(ProductLoading());
      try {
        allProducts = await api.fetchProducts();
        emit(ProductLoaded(allProducts));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<SearchProducts>((e, emit) {
      final filtered =
          allProducts
                  .where(
                    (p) =>
                        p.title.toLowerCase().contains(e.query.toLowerCase()),
                  )
                  .toList()
              as List<Product>;
      emit(ProductLoaded(filtered));
    });
  }
}
