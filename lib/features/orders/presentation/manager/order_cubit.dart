import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/domain/useCase/add_order_use_case.dart';
import 'package:kahwa/features/orders/domain/useCase/get_order_use_case.dart';
import 'package:kahwa/features/orders/domain/useCase/update_order_status_use_case.dart';
import '../../../../core/result.dart';

part 'order_state.dart';
class OrderCubit extends Cubit<OrderState> {
  final AddOrderUseCase addOrderUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;
  final GetOrderUseCase getOrderUseCase;
  StreamSubscription<Result<List<OrderEntity>>>? _streamSubscription;
  OrderCubit({required this.addOrderUseCase, required this.updateOrderStatusUseCase, required this.getOrderUseCase}) : super(OrderInitial());
  List<OrderEntity> allOrders = [];
  void getOrder(){
    emit(OrderLoading());
    _streamSubscription=getOrderUseCase.call().listen((event){
      if(event is Success<List<OrderEntity>>){
        allOrders=event.data;
        emit(OrderSuccess(data: event.data));

      }else if(event is Failure<List<OrderEntity>>){
        emit(OrderFailure(errMessage: event.errMessage));
      }
    });
  }
  Future<void>addOrder(OrderEntity order)async {

    final result=await addOrderUseCase.call(order);
    if (result is Failure <void>){
      emit(OrderFailure(errMessage: result.errMessage));

    }

  }
  Future<void>updateOrderStatus(String id,String status)async{
    final result=await updateOrderStatusUseCase.call(id,status);
    if(result is Failure<void>){
      emit(OrderFailure(errMessage: result.errMessage));
    }
  }
  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
