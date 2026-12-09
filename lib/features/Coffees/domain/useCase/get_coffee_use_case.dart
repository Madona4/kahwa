import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:kahwa/features/Coffees/domain/repo/coffee_repo.dart';

import '../../../../core/result.dart';

class GetCoffeeUseCase {
  final CoffeeRepo _repo;
  GetCoffeeUseCase({ required this._repo});
  Stream<Result<List<CoffeeEntity>>> call(){
    return _repo.getCoffee();

  }
}