import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/bloc/app_header_state.dart';

class AppHeaderCubit extends Cubit<AppHeaderState> {
  final LogoutUserUseCase logoutUserUseCase;
  final DeleteTransactionsUseCase deleteTransactionsUseCase;

  AppHeaderCubit({
    required this.logoutUserUseCase,
    required this.deleteTransactionsUseCase,
  }) : super(AppHeaderInitial());

  Future<void> logout() async {
    try {
      await Future.wait([
        logoutUserUseCase.execute(),
        deleteTransactionsUseCase.execute(),
      ]);
      emit(LogoutSuccess());
    } catch (e) {
      emit(LogoutFailure(e.toString()));
    }
  }
}
