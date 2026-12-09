import 'package:kahwa/features/categories/domain/entities/category_entity.dart';
import 'package:kahwa/features/categories/domain/repo/category_repo.dart';

import '../../../../core/result.dart';

class GetAllCategoryUseCase {
  final CategoryRepo _repo;
GetAllCategoryUseCase({required this._repo});


Stream<Result<List<CategoryEntity>>> call(){
  return _repo.getAllCategories();

}
}