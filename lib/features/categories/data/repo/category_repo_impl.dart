import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kahwa/core/result.dart';
import 'package:kahwa/features/categories/data/data%20source/remote/firebase/category_firebase_data_source.dart';
import 'package:kahwa/features/categories/data/model/category_model.dart';
import 'package:kahwa/features/categories/domain/entities/category_entity.dart';
import 'package:kahwa/features/categories/domain/repo/category_repo.dart';
class CategoryRepoImpl implements CategoryRepo {
  final CategoryFirebaseDataSource dataSource;

  CategoryRepoImpl({required this.dataSource});

  @override
  Future<Result<void>> addCategory(String name) async {
    try {
      await dataSource.addCategory(name);
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> deleteCategory(String id) async {
    try {
      await dataSource.deleteCategory(id);
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }

  @override
  Stream<Result<List<CategoryEntity>>> getAllCategories() {
    return dataSource.getAllCategories().transform(
        StreamTransformer.fromHandlers(
          handleData: (data, sink) {
            sink.add(
                Success(data: data.map((item) => item.toEntity()).toList()));
          },
          handleError: (error, stackTrace, sink) =>
              sink.add(Failure(errMessage: error.toString())),
        )
    );
  }

  @override
  Future<Result<void>> updateCategory(CategoryEntity category) async {
    try {
      await dataSource.updateCategory(
          CategoryModel(id: category.id, name: category.name));
      return Success(data: null);
    }
    catch (e) {
      return Failure(errMessage: e.toString());
    }
  }
}
