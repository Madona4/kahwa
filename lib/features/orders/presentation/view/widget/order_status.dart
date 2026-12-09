import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/di.dart';
import '../../../domain/entities/order_entity.dart';
import '../../manager/order_cubit.dart';
class OrderStatus extends StatelessWidget {
  const OrderStatus({
    super.key,
    required this.coffee,
  });
  final OrderEntity coffee;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            coffee.name ?? '',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xff302017),
            ),
          ),
        ),
        Text(
          '${coffee.price ?? 0} EGP',
          style: const TextStyle(color: Color(0xff6f4e37)),
        ),
        const SizedBox(width: 10),
        Text(
          coffee.status ?? '',
          style: const TextStyle(color: Colors.green),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            getIt<OrderCubit>()
                .updateOrderStatus(coffee.id ?? '', 'done');
          },
          child: const Icon(
            Icons.check_circle_outline,
            color: Color(0xff6f4e37),
          ),
        ),
      ],
    );
  }
}