import 'dart:async';

import 'package:kahwa/core/result.dart';
import 'package:kahwa/features/Coffees/data/data%20source/remote/firebase/coffee_firebase_data_source.dart';
import 'package:kahwa/features/Coffees/data/model/coffee_model.dart';
import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:kahwa/features/Coffees/domain/repo/coffee_repo.dart';

import '../data source/local/menu_local_data_source.dart';

class CoffeeRepoImpl implements CoffeeRepo {
  final CoffeeFirebaseDataSource dataSource;
  final MenuLocalDataSource localDataSource;
  CoffeeRepoImpl({ required this.dataSource, required this.localDataSource});
  @override
  Future<Result<void>> addCoffee(CoffeeEntity coffee)async {
    try {
      await dataSource.addCoffee( CoffeeModel(name: coffee.name,category: coffee.category,id: coffee.id,price: coffee.price,rating: coffee.rating,imageUrl: coffee.imageUrl));
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }
  @override
  Future<Result<void>> deleteCoffee(String id)async {
    try{
      await dataSource.deleteCoffee(id);
      return Success(data: null);
    }
    catch(e){
      return Failure(errMessage: e.toString());

    }
  }
  @override
  Stream<Result<List<CoffeeEntity>>> getCoffee() {
    return dataSource.getCoffee().transform(
        StreamTransformer.fromHandlers(
          handleData: (data,sink){

            sink.add(Success(data: data.map((item)=>item.toEntity()).toList()));
            localDataSource.saveCoffees(data.map((e) => {...e.toJson(), 'id': e.id}).toList());

          },

          handleError: (error, stackTrace, sink) {
            final cached = getCachedCoffees();
            sink.add(Success(data: cached));
          },
        )
    );
  }
  @override
  Future<Result<void>> updateCoffee(CoffeeEntity coffee) async{
    try {
      await dataSource.updateCoffee( CoffeeModel.fromEntity(coffee));
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }
  List<CoffeeEntity> getCachedCoffees() {
    final maps =  localDataSource.getCachedCoffees();
    return maps.map((m) => CoffeeModel.fromJson(m, m['id']).toEntity()).toList();
  }
}