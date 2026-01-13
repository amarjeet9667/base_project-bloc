import 'package:base_bloc/core/errors/error_mapper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;

  AuthCubit(this._loginUseCase) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    final result = await _loginUseCase(LoginParams(email: email, password: password));
    emit(
      result.fold(
        (failure) => AuthError(ErrorMapper.map(failure)),
        (user) => AuthAuthenticated(user),
      ),
    );
  }
}
