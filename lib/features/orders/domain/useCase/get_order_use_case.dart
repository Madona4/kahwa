import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/domain/repo/order_repo.dart';

import '../../../../core/result.dart';

class GetOrderUseCase {
  final OrderRepo _repo;
  GetOrderUseCase({ required this._repo});
  Stream<Result<List<OrderEntity>>>call(){
    return _repo.getOrder();
  }
}