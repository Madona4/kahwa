import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:kahwa/features/orders/domain/entities/cart_entity.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<List<CartEntity>> {
  CartCubit() : super([]);
  void addItem({required String id, required String name, required double price, required String imageUrl}) {
    final items = List<CartEntity>.from(state);
    final index = items.indexWhere((e) => e.id == id);
    if (index != -1) {
      items[index].quantity = items[index].quantity + 1;
    } else {
      items.add(CartEntity(id: id, name: name, price: price, imageUrl: imageUrl));
    }
    emit(items);
  }

  void decrease(String id) {
    final items = List<CartEntity>.from(state);
    final index = items.indexWhere((e) => e.id == id);
    if (index == -1) return;
    if (items[index].quantity > 1) {
      items[index].quantity = items[index].quantity - 1;
    } else {
      items.removeAt(index);
    }
    emit(items);
  }

}
