
import '../entities/user_entity.dart';
import '../repo/auth_repo.dart';

class SignInUseCase {

  AuthRepo authRepo;
  SignInUseCase({required this.authRepo});
  Future<UserEntity>call({required String email,required String password}) async{
    return await authRepo.SignIn(email: email, password: password);


}




}