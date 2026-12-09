import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/orders/domain/entities/cart_entity.dart';
import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/presentation/manager/cart_cubit.dart';
import 'package:kahwa/features/orders/presentation/manager/order_cubit.dart';
import 'package:kahwa/features/orders/presentation/view/confirm_view.dart';
import 'package:kahwa/features/orders/presentation/view/widget/cart_item_card.dart';
import 'package:kahwa/features/orders/presentation/view/widget/empty_card.dart';
import 'package:kahwa/features/orders/presentation/view/widget/order_confirm_button.dart';
import 'package:kahwa/features/orders/presentation/view/widget/order_summary_card.dart';
import '../../../../core/di.dart';
class OrderView extends StatefulWidget {
  const OrderView({super.key});

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        title: const Text(
          'My Cart',
          style: TextStyle(color: Color(0xff302017)),
        ),
      ),
      body: BlocBuilder<CartCubit, List<CartEntity>>(
        bloc: getIt<CartCubit>(),
        builder: (context, items) {
          if (items.isEmpty) {
            return const EmptyCartWidget();
          }

          double subtotal = 0;
          for (final item in items) {
            subtotal = subtotal + item.price * item.quantity;
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return CartItemCard(
                      name: item.name,
                      price: item.price,
                      quantity: item.quantity,
                      imageUrl: item.imageUrl,
                      onIncrease: () => getIt<CartCubit>().addItem(
                        id: item.id,
                        name: item.name,
                        price: item.price,
                        imageUrl: item.imageUrl,
                      ),
                      onDecrease: () => getIt<CartCubit>().decrease(item.id),
                    );
                  },
                ),
              ),
              OrderSummaryCard(subtotal: subtotal),
              OrderConfirmButton(
                onPressed: () {
                  getIt<OrderCubit>().addOrder(
                    OrderEntity(
                      name: items
                          .map((e) => '${e.name} :${e.quantity}')
                          .join(', '),
                      price: subtotal + 2.50,
                      status: 'pending',
                    ),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ConfirmView()),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}


