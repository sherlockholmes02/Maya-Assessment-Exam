import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_event.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUsecase loginUsecase;
  final SaveUserUseCase saveUserUseCase;
  final GetUserUseCase getUserUseCase;

  LoginBloc({
    required this.loginUsecase,
    required this.saveUserUseCase,
    required this.getUserUseCase,
  }) : super(LoginInitial()) {
    on<LoginRequested>(_login);
    on<GetUserRequested>(_getUser);
  }

  void _login(LoginRequested event, Emitter<LoginState> emit) async {
    final loginParam = event.loginParam;
    emit(LoginLoading());
    try {
      final loginResult = await loginUsecase.execute(loginParam);

      if (loginResult.isLeft) {
        emit(LoginFailure(loginResult.left.message));
        return;
      }

      final user = loginResult.right;

      // Save user locally
      final saveResult = await saveUserUseCase.execute(user);

      if (saveResult.isLeft) {
        emit(LoginFailure(saveResult.left.message));
        return;
      }

      emit(LoginSuccess(user: saveResult.right));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  void _getUser(GetUserRequested event, Emitter<LoginState> emit) async {
    try {
      final user = await getUserUseCase.execute();
      user.fold((failure) {}, (user) {
        if (user != null) {
          emit(LoginSuccess(user: user));
        }
      });
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
