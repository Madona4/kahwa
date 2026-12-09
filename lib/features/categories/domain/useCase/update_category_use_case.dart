import 'package:kahwa/features/categories/domain/entities/category_entity.dart';
import 'package:kahwa/features/categories/domain/repo/category_repo.dart';

import '../../../../core/result.dart';

class UpdateCategoryUseCase {
  final CategoryRepo _repo;
  UpdateCategoryUseCase({required this._repo});
  Future<Result<void>>call(CategoryEntity category){
    return _repo.updateCategory(category);
  }

  }
