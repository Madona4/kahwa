import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/features/categories/data/data%20source/remote/firebase/category_firebase_data_source.dart';
import 'package:kahwa/features/categories/data/model/category_model.dart';

class CategoryFirebaseDataSourceImpl implements CategoryFirebaseDataSource {
  final FirebaseFirestore firestore;
  CategoryFirebaseDataSourceImpl({required this.firestore});
  @override
  Future<void> addCategory(String name) async{
   await firestore.collection('categories').add({'name':name});
  }
  @override
  Future<void> deleteCategory(String id) async{
    await firestore.collection('categories').doc(id).delete();

  }
  @override
  Stream<List<CategoryModel>> getAllCategories() {
    return firestore
        .collection('categories')
        .snapshots()
        .map((data) => data.docs
        .map((doc) => CategoryModel.fromFirestore(doc)
    )
        .toList());

  }
  @override
  Future<void> updateCategory(CategoryModel category)async {
    await firestore.collection('categories').doc(category.id).update(category.toMap());

  }
}