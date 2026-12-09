import 'dart:async';

import 'package:kahwa/core/result.dart';
import 'package:kahwa/features/Coffees/data/model/coffee_model.dart';
import 'package:kahwa/features/orders/data/data%20source/remote/firebase/order_firebase_data_source.dart';
import 'package:kahwa/features/orders/data/model/order_model.dart';
import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/domain/repo/order_repo.dart';

class OrderRepoImpl implements OrderRepo{
 final OrderFirebaseDataSource dataSource;
 OrderRepoImpl({ required this.dataSource});
  @override
  Future<Result<void>> addOrder(OrderEntity order) async {
    try {
      await dataSource.addOrder(OrderModel(name: order.name,id: order.id,price: order.price,status: order.status));
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }

  }
  @override
  Stream<Result<List<OrderEntity>>> getOrder() {
    return dataSource.getOrder().transform(
        StreamTransformer.fromHandlers(
          handleData: (data,sink){

            sink.add(Success(data: data.map((item)=>item.toEntity()).toList()));
          },
          handleError: (error,stackTrace,sink) => sink.add(Failure(errMessage: error.toString())),
        )
    );
  }
  @override
  Future<Result<void>> updateOrderStatus(String id, String status) async {
    try {
      await dataSource.updateOrderStatus(id, status);
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }
  }

