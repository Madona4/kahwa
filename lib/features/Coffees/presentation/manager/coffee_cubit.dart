import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:meta/meta.dart';

import '../../../../core/result.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../domain/useCase/add_coffee_use_case.dart';
import '../../domain/useCase/delete_coffee_use_case.dart';
import '../../domain/useCase/get_coffee_use_case.dart';
import '../../domain/useCase/update_coffee_use_case.dart';

part 'coffee_state.dart';
class CoffeeCubit extends Cubit<CoffeeState> {
  final AddCoffeeUseCase addCoffeeUseCase;
  final DeleteCoffeeUseCase deleteCoffeeUseCase;
  final GetCoffeeUseCase getCoffeeUseCase;
  final UpdateCoffeeUseCase updateCoffeeUseCase;
  StreamSubscription<Result<List<CoffeeEntity>>>? _streamSubscription;
  CoffeeCubit({   required this.addCoffeeUseCase, required this.deleteCoffeeUseCase, required this.getCoffeeUseCase, required this.updateCoffeeUseCase}): super(CoffeeInitial());
  List<CoffeeEntity> allCoffees = [];
  void getCoffee(){
    emit(CoffeeLoading());
    _streamSubscription=getCoffeeUseCase.call().listen((event){
      if(event is Success<List<CoffeeEntity>>){
        allCoffees=event.data;
        emit(CoffeeSuccess(data: event.data));

      }else if(event is Failure<List<CoffeeEntity>>){
        emit(CoffeeFailure(errMessage: event.errMessage));
      }
    });
  }
  Future<void>addCoffee(CoffeeEntity coffee)async {

    final result=await addCoffeeUseCase.call(coffee);
    if (result is Failure <void>){
      emit(CoffeeFailure(errMessage: result.errMessage));

    }

  }
  Future<void>deleteCoffee(String id)async{

    final result=await deleteCoffeeUseCase.call(id);
    if(result is Failure <void>){
      emit(CoffeeFailure(errMessage: result.errMessage));
    }
  }
  Future<void>updateCoffee(CoffeeEntity coffee)async{
    final result=await updateCoffeeUseCase.call(coffee);
    if(result is Failure<void>){
      emit(CoffeeFailure(errMessage: result.errMessage));
    }
  }
  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
  void searchCoffee(String text) {
    final result = allCoffees
        .where((c) => (c.name ?? '').toLowerCase().contains(text.toLowerCase()))
        .toList();
    emit(CoffeeSuccess(data: result));
  }
  void filterByCategory(String category){
    if (category=='All'){
      emit(CoffeeSuccess(data: allCoffees));
    }else{
      final result = allCoffees.where((c) => c.category == category).toList();
      emit(CoffeeSuccess(data:result));
    }

  }

}
