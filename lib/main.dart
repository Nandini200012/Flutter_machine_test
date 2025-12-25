import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machine_task/app.dart';
import 'package:flutter_machine_task/bloc/cart/cart_bloc.dart';
import 'package:flutter_machine_task/bloc/product/product_bloc.dart';
import 'package:flutter_machine_task/bloc/product/product_event.dart';
import 'package:flutter_machine_task/bloc/wishlist/wishlist_bloc.dart';
import 'package:flutter_machine_task/core/api/api_service.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProductBloc(ApiService())..add(FetchProducts()),
        ),
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => WishlistBloc()),
      ],
      child: const MyApp(),
    ),
  );
}
