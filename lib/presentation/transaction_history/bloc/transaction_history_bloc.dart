import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_event.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_state.dart';

class TransactionHistoryBloc
    extends Bloc<TransactionHistoryEvent, TransactionHistoryState> {
  final GetTransactionsUseCase getTransactionsUseCase;
  final SaveTransactionsUseCase saveTransactionsUseCase;
  final GetLocalTransactionsUseCase getLocalTransactionsUseCase;
  final InternetConnection internetConnection;

  TransactionHistoryBloc({
    required this.getTransactionsUseCase,
    required this.saveTransactionsUseCase,
    required this.getLocalTransactionsUseCase,
    required this.internetConnection,
  }) : super(TransactionHistoryInitial()) {
    on<GetTransactionHistoryRequested>(_getTransactions);
  }

  void _getTransactions(
    GetTransactionHistoryRequested event,
    Emitter<TransactionHistoryState> emit,
  ) async {
    emit(TransactionHistoryLoading());
    try {
      if (await internetConnection.hasInternetAccess) {
        // Remote fetching of transaction list
        final transactionsResult = await getTransactionsUseCase.execute();

        if (transactionsResult.isLeft) {
          emit(GetTransactionHistoryFailure(transactionsResult.left.message));
          return;
        }

        final transactions = transactionsResult.right;

        // Save transactions locally
        final saveResult = await saveTransactionsUseCase.execute(transactions);

        if (saveResult.isLeft) {
          emit(GetTransactionHistoryFailure(saveResult.left.message));
          return;
        }

        emit(GetTransactionHistorySucccess(transactions: saveResult.right));
      } else {
        // Local get of transaction list
        final transactionsResult = await getLocalTransactionsUseCase.execute();
        transactionsResult.fold(
          (left) {
            emit(GetTransactionHistoryFailure(left.message));
          },
          (transactions) {
            emit(GetTransactionHistorySucccess(transactions: transactions));
          },
        );
      }
    } catch (e) {
      emit(GetTransactionHistoryFailure(e.toString()));
    }
  }
}
