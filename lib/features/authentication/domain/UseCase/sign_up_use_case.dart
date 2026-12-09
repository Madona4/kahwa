

import '../entities/user_entity.dart';
import '../repo/auth_repo.dart';

class SignUpUseCase {
AuthRepo authRepo;
SignUpUseCase({required this.authRepo});
Future<UserEntity>call({required String email,required String password}) async{
  return await authRepo.SignUp(email: email, password: password);
}


}