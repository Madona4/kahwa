import 'package:kahwa/features/Coffees/domain/repo/coffee_repo.dart';

import '../../../../core/result.dart';

class DeleteCoffeeUseCase {
  final CoffeeRepo _repo;
  DeleteCoffeeUseCase({required this._repo});
  Future<Result<void>>call(String id){
    return _repo.deleteCoffee(id);
  }
}