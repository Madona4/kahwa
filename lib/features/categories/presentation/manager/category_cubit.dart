import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:kahwa/features/categories/domain/entities/category_entity.dart';
import 'package:kahwa/features/categories/domain/useCase/add_category_use_case.dart';
import 'package:kahwa/features/categories/domain/useCase/delete_category_use_case.dart';
import 'package:kahwa/features/categories/domain/useCase/get_all_category_use_case.dart';
import 'package:kahwa/features/categories/domain/useCase/update_category_use_case.dart';
import 'package:meta/meta.dart';

import '../../../../core/result.dart';
part 'category_state.dart';
class CategoryCubit extends Cubit<CategoryState> {
 final AddCategoryUseCase addCategoryUseCase;
 final DeleteCategoryUseCase deleteCategoryUseCase;
  final GetAllCategoryUseCase getAllCategoryUseCase;
 final UpdateCategoryUseCase updateCategoryUseCase;
  StreamSubscription<Result<List<CategoryEntity>>>? _streamSubscription;

  CategoryCubit({required this.updateCategoryUseCase,required this.getAllCategoryUseCase,required this.deleteCategoryUseCase,required this.addCategoryUseCase}) : super(CategoryInitial());
 List<CategoryEntity> allCategory = [];
  void getCategory(){
    emit(CategoryLoading());
   _streamSubscription=getAllCategoryUseCase.call().listen((event){
     if(event is Success<List<CategoryEntity>>){
       allCategory=event.data;
       emit(CategorySuccess(data: event.data));

     }else if(event is Failure<List<CategoryEntity>>){
       emit(CategoryFailure(errMessage: event.errMessage));
     }
   });
 }
Future<void>addCategory(String name)async {

  final result=await addCategoryUseCase.call(name);
  if (result is Failure <void>){
    emit(CategoryFailure(errMessage: result.errMessage));

  }

}
Future<void>deleteCategory(String id)async{

    final result=await deleteCategoryUseCase.call(id);
    if(result is Failure <void>){
      emit(CategoryFailure(errMessage: result.errMessage));
    }
}
Future<void>updateCategory(CategoryEntity category)async{
    final result=await updateCategoryUseCase.call(category);
    if(result is Failure<void>){
      emit(CategoryFailure(errMessage: result.errMessage));
    }
}

 @override
 Future<void> close() {
   _streamSubscription?.cancel();
   return super.close();
 }

}
