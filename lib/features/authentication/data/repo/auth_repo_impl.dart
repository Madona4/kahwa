
import '../../domain/entities/user_entity.dart';
import '../../domain/repo/auth_repo.dart';
import '../data source/auth_remote_data_source.dart';
import '../model/user_model.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepoImpl(this.authRemoteDataSource);
  @override
  Future<UserEntity> SignIn({required String email, required String password}) async {
    final userModel=await authRemoteDataSource.signIn(email: email, password: password);
    return userModel.toEntity();
  }

  @override
  Future<UserEntity> SignUp({required String email, required String password}) async{
    final UserModel userModel =
        await authRemoteDataSource.signUp(email: email, password: password);
    return userModel.toEntity();
  }





}
