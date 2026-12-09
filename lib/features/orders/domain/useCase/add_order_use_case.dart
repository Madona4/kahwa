import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/domain/repo/order_repo.dart';

import '../../../../core/result.dart';

class AddOrderUseCase {
  final OrderRepo _repo;
  AddOrderUseCase({required this._repo});
  Future<Result<void>>call(OrderEntity order){
    return _repo.addOrder(order);

  }
}