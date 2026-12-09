import 'package:kahwa/features/orders/domain/entities/order_entity.dart';

import '../../../../core/result.dart';

abstract class OrderRepo {
  Stream<Result<List<OrderEntity>>>getOrder();
  Future<Result<void>> addOrder(OrderEntity order);
  Future<Result<void>> updateOrderStatus(String id,String status);

}