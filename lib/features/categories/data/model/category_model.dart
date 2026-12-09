import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/features/categories/domain/entities/category_entity.dart';

class CategoryModel {
  final String ?name;
  final String?id;
  CategoryModel({this.id,this.name});
  factory CategoryModel.fromFirestore(DocumentSnapshot doc) {
    final map = doc.data() as Map<String, dynamic>;
    return CategoryModel(id: doc.id, name: map['name']);
  }

  Map<String, dynamic> toMap(){
    return {'name': name};

  }

  CategoryEntity toEntity() {
    return CategoryEntity(id: id, name: name);

  }
}