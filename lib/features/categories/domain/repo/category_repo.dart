import 'package:kahwa/features/categories/domain/entities/category_entity.dart';

import '../../../../core/result.dart';

abstract class CategoryRepo {
  Stream<Result<List<CategoryEntity>>>getAllCategories();
  Future<Result<void>> addCategory(String name);
  Future<Result<void>> updateCategory(CategoryEntity category);
  Future<Result<void>> deleteCategory(String id);

}