import 'package:kahwa/features/Coffees/data/model/coffee_model.dart';

abstract class CoffeeFirebaseDataSource {
  Stream<List<CoffeeModel>>getCoffee();
  Future<void>addCoffee(CoffeeModel coffee);
  Future<void>deleteCoffee(String id);
  Future<void>updateCoffee(CoffeeModel coffee);
}