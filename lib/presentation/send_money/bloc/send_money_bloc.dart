import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_event.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_state.dart';

class SendMoneyBloc extends Bloc<SendMoneyEvent, SendMoneyState> {
  final GetUserUseCase getUserUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final AddTransactionUseCase addTransactionUseCase;
  final GetLocalTransactionsUseCase getLocalTransactionsUseCase;

  SendMoneyBloc({
    required this.getUserUseCase,
    required this.updateUserUseCase,
    required this.addTransactionUseCase,
    required this.getLocalTransactionsUseCase,
  }) : super(SendMoneyInitial()) {
    on<GetUserRequested>(_getUser);
    on<SendMoneyRequested>(_sendMoney);
  }

  void _getUser(GetUserRequested event, Emitter<SendMoneyState> emit) async {
    emit(SendMoneyLoading());
    try {
      final user = await getUserUseCase.execute();
      user.fold(
        (failure) {
          emit(GetUserFailure(failure.message));
        },
        (user) {
          if (user != null) {
            emit(GetUserSuccess(user: user));
          } else {
            emit(GetUserFailure(Strings.unknownError));
          }
        },
      );
    } catch (e) {
      emit(GetUserFailure(e.toString()));
    }
  }

  void _sendMoney(
    SendMoneyRequested event,
    Emitter<SendMoneyState> emit,
  ) async {
    emit(SendMoneyLoading());
    try {
      List<Transaction> transactions = [];
      final user = event.user.copyWith(
        balance: event.user.balance - event.balance,
      );
      final userResult = await updateUserUseCase.execute(user);

      if (userResult.isLeft) {
        emit(SendMoneyFailure(userResult.left.message));
        return;
      }

      final getTransactionsResult = await getLocalTransactionsUseCase.execute();

      if (getTransactionsResult.isLeft &&
          getTransactionsResult.left.responseCode != 204) {
        emit(SendMoneyFailure(getTransactionsResult.left.message));
        return;
      } else if (getTransactionsResult.isRight) {
        transactions = getTransactionsResult.right;
      }

      final saveResult = await addTransactionUseCase.execute(
        Transaction(
          id: transactions.length + 1,
          activity: Strings.moneySent,
          completed: true,
          amount: event.balance,
          date: DateFormat(dateFormat).format(DateTime.now()),
        ),
      );

      if (saveResult.isLeft) {
        emit(SendMoneyFailure(saveResult.left.message));
        return;
      }

      emit(SendMoneySuccess(user: user));
    } catch (e) {
      emit(SendMoneyFailure(e.toString()));
    }
  }
}
