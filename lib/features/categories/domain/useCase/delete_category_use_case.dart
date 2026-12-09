import 'package:kahwa/features/categories/domain/repo/category_repo.dart';

import '../../../../core/result.dart';

class DeleteCategoryUseCase {
  final CategoryRepo _repo;
  DeleteCategoryUseCase({ required this._repo});
  Future<Result<void>>call(String id){
    return _repo.deleteCategory(id);
  }
}