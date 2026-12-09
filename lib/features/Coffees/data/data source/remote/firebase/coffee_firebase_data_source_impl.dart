import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/features/Coffees/data/data%20source/remote/firebase/coffee_firebase_data_source.dart';
import 'package:kahwa/features/Coffees/data/model/coffee_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class CoffeeFirebaseDataSourceImpl implements CoffeeFirebaseDataSource {
  final FirebaseFirestore firestore;
  CoffeeFirebaseDataSourceImpl({required this.firestore});

  @override
  Future<void> addCoffee(CoffeeModel coffee) async{
    print('CHECK ' + coffee.toJson().toString());

    await firestore.collection('coffees').add(coffee.toJson());
  }

  @override
  Future<void> deleteCoffee(String id) async{
    await firestore.collection('coffees').doc(id).delete();

  }

  @override
  Stream<List<CoffeeModel>> getCoffee() {
   return firestore.collection('coffees').
   snapshots()
       .map((data) => data.docs
       .map((doc) => CoffeeModel.fromJson(doc.data(), doc.id)
   )
       .toList());

  }

  @override
  Future<void> updateCoffee(CoffeeModel coffee)async
  {
    await firestore.collection('coffees').doc(coffee.id).update(coffee.toJson());

  }
}

