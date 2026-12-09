
import 'package:kahwa/features/categories/domain/repo/category_repo.dart';
import '../../../../core/result.dart';
class AddCategoryUseCase {
  final CategoryRepo _repo;
  AddCategoryUseCase({ required this._repo});
 Future<Result<void>>call(String name){
  return _repo.addCategory(name);
  }
}
