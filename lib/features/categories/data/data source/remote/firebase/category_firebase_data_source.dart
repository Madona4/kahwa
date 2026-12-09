import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/features/categories/data/model/category_model.dart';
import 'package:kahwa/features/categories/domain/entities/category_entity.dart';

abstract class CategoryFirebaseDataSource {

  Stream<List<CategoryModel>>getAllCategories();
  Future<void>addCategory(String name);
  Future<void>deleteCategory(String id);
  Future<void>updateCategory(CategoryModel category);


  }

