import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';

import '../../../../core/result.dart';
import '../../../categories/domain/entities/category_entity.dart';

abstract class CoffeeRepo {

  Stream<Result<List<CoffeeEntity>>>getCoffee();
  Future<Result<void>> addCoffee(CoffeeEntity coffee);
  Future<Result<void>> updateCoffee(CoffeeEntity coffee);
  Future<Result<void>> deleteCoffee(String id);


}