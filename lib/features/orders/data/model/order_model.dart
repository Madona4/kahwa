import 'package:kahwa/features/orders/domain/entities/order_entity.dart';

class OrderModel {
  final String ?name;
  final double ?price;
  final String?id;
  final String? status;
  OrderModel({ this.name, this.price, this.id, this.status});
  factory OrderModel.fromJson(Map<String,dynamic>json,String id){
    return OrderModel(
        id:id,
        name:json['name'],
        price: (json['price'] as num?)?.toDouble(),
      status: json['status'],



    );
  }
  Map<String,dynamic>toJson(){
    return{
      'name':name,
      'price':price,
      'status':status

    };
  }
  factory OrderModel.fromEntity(OrderEntity e){
    return OrderModel(id:e.id,name:e.name,price:e.price,status: e.status);
  }
  OrderEntity toEntity(){
    return OrderEntity(
        id:id,
        name: name,
        price: price,
      status: status

    );
  }

}