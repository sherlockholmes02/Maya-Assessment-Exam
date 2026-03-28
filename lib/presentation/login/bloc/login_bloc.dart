import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_event.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUsecase loginUsecase;

  LoginBloc({required this.loginUsecase}) : super(LoginInitial()) {
    on<LoginRequested>(_login);
  }

  void _login(LoginRequested event, Emitter<LoginState> emit) async {
    final loginParam = event.loginParam;
    emit(LoginLoading());
    try {
      final result = await loginUsecase.execute(loginParam);
      if (result.isRight) {
        emit(LoginSuccess(user: result.right));
      } else {
        emit(LoginFailure(result.left.message));
      }
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
