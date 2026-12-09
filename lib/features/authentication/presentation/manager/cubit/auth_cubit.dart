
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/UseCase/sign_in_use_case.dart';
import '../../../domain/UseCase/sign_up_use_case.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  SignInUseCase signInUseCase;
  SignUpUseCase signUpUseCase;
  AuthCubit({required this.signInUseCase,required this.signUpUseCase}):super(AuthInitial());
  Future<void>signIn({
    required String email,
    required  String password
  })async{
    emit(AuthLoading());
    try{
      final userEntity=await signInUseCase.call(email: email, password: password);
      emit(AuthSuccess(userEntity));
    }
    catch (e){
      emit(AuthError(e.toString()));

    }

  }
  Future<void>signUp({
    required String email,
    required  String password
  })async{
    emit(AuthLoading());
    try{
      final userEntity=await signUpUseCase.call(email: email, password: password);
      emit(AuthSuccess(userEntity));
    }
    catch (e){
      emit(AuthError(e.toString()));

    }

  }


}