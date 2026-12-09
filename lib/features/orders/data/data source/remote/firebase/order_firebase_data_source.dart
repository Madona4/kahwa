import 'package:kahwa/features/orders/data/model/order_model.dart';

abstract class OrderFirebaseDataSource {
  Stream<List<OrderModel>>getOrder();
  Future<void>addOrder(OrderModel order);

  Future<void>updateOrderStatus(  String id,String status);

}