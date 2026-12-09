import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/features/orders/data/data%20source/remote/firebase/order_firebase_data_source.dart';
import 'package:kahwa/features/orders/data/model/order_model.dart';

class OrderFirebaseDataSourceImpl implements OrderFirebaseDataSource {
  final FirebaseFirestore firestore;
  OrderFirebaseDataSourceImpl({required this.firestore});
  @override
  Future<void> addOrder(OrderModel order)async {
    await firestore.collection('orders').add(order.toJson());

  }
  @override
  Stream<List<OrderModel>> getOrder(){
    return firestore.collection('orders').
    snapshots()
        .map((data) => data.docs
        .map((doc) => OrderModel.fromJson(doc.data(), doc.id)
    )
        .toList());

  }

  @override
  Future<void> updateOrderStatus(String id, String status)async {
    await firestore.collection('orders').doc(id).update({'status':status});

  }

}