import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:kahwa/features/Coffees/domain/repo/coffee_repo.dart';

import '../../../../core/result.dart';

class UpdateCoffeeUseCase {
  final CoffeeRepo _repo;
  UpdateCoffeeUseCase({ required this._repo});
  Future<Result<void>>call(CoffeeEntity coffee){
    return _repo.updateCoffee(coffee);
  }
}