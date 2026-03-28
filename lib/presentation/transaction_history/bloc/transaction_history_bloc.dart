import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_event.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_state.dart';

class TransactionHistoryBloc
    extends Bloc<TransactionHistoryEvent, TransactionHistoryState> {
  final GetTransactionsUseCase getTransactionsUseCase;

  TransactionHistoryBloc({required this.getTransactionsUseCase})
    : super(TransactionHistoryInitial()) {
    on<GetTransactionHistoryRequested>(_getTransactions);
  }

  void _getTransactions(
    GetTransactionHistoryRequested event,
    Emitter<TransactionHistoryState> emit,
  ) async {
    emit(TransactionHistoryLoading());
    try {
      final transactions = await getTransactionsUseCase.execute();
      transactions.fold(
        (failure) {
          emit(GetTransactionHistoryFailure(failure.message));
        },
        (transactions) {
          emit(GetTransactionHistorySucccess(transactions: transactions));
        },
      );
    } catch (e) {
      emit(GetTransactionHistoryFailure(e.toString()));
    }
  }
}
