import 'package:kahwa/features/orders/domain/repo/order_repo.dart';

import '../../../../core/result.dart';

class UpdateOrderStatusUseCase {
  final OrderRepo _repo;
  UpdateOrderStatusUseCase({ required this._repo});
  Future<Result<void>>call(String id,String status){
    return _repo.updateOrderStatus(id, status);
  }
}