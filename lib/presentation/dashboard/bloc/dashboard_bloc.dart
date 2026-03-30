import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetUserUseCase getUserUseCase;
  final GetLocalTransactionsUseCase getLocalTransactionsUseCase;
  final GetTransactionsUseCase getTransactionsUseCase;

  DashboardBloc({
    required this.getUserUseCase,
    required this.getLocalTransactionsUseCase,
    required this.getTransactionsUseCase,
  }) : super(DashboardInitial()) {
    on<DashboardDetailsRequested>(_getDashboardDetails);
  }

  void _getDashboardDetails(
    DashboardDetailsRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardDetailsLoading());

    final userResult = await getUserUseCase.execute();

    List<Transaction> remoteTransactions = [], localTransactions = [];

    if (userResult.isLeft) {
      emit(GetUserFailure(userResult.left.message));
      return;
    }

    final getTransactionsResult = await getTransactionsUseCase.execute();

    if (getTransactionsResult.isRight) {
      remoteTransactions = getTransactionsResult.right;
    }

    final getLocalTransactionsResult = await getLocalTransactionsUseCase
        .execute();

    if (getLocalTransactionsResult.isRight) {
      localTransactions = getLocalTransactionsResult.right;
    }

    final map = {
      for (var transaction in localTransactions) transaction.id: transaction,
      for (var transaction in remoteTransactions) transaction.id: transaction,
    };

    if (userResult.right != null) {
      emit(
        GetDashboardDetailsSuccess(
          user: userResult.right!,
          transactions: map.values.toList()
            ..sort((a, b) {
              return DateFormat(
                dateFormat,
              ).parse(b.date).compareTo(DateFormat(dateFormat).parse(a.date));
            }),
        ),
      );
    }
  }
}
