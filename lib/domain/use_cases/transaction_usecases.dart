import 'package:either_dart/either.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/repositories/transaction_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/base_usecase.dart';
import 'package:random_datetime/random_dt_options.dart';
import '../entities/failure/failure.dart';
import 'package:random_datetime/random_datetime.dart';

const String dateFormat = "MMMM d, yyyy hh:mm a";

class GetTransactionsUseCase extends UseCaseNoParam<List<Transaction>> {
  final TransactionRepository repository;

  GetTransactionsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Transaction>>> execute() async {
    return await repository.fetchTodos().fold(
      (left) {
        return Left(left);
      },
      (todos) {
        if (todos.isEmpty) {
          return Left(Failure(message: Strings.transactionsEmpty));
        }

        List<Transaction> transactions =
            todos.map((todo) {
              return Transaction(
                id: todo.id ?? 0,
                activity: todo.title ?? '',
                completed: todo.completed == true,
                amount: todo.id ?? 0.0,
                date: DateFormat(dateFormat).format(
                  RandomDateTime(
                    options: RandomDTOptions(
                      startYear: 2024,
                      endYear: 2025,
                      allowPastDates: true,
                    ),
                  ).random(),
                ),
              );
            }).toList()..sort((a, b) {
              return DateFormat(
                dateFormat,
              ).parse(b.date).compareTo(DateFormat(dateFormat).parse(a.date));
            });

        return Right(transactions);
      },
    );
  }
}

class SaveTransactionsUseCase
    extends UseCase<List<Transaction>, List<Transaction>> {
  final TransactionRepository repository;

  SaveTransactionsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Transaction>>> execute(
    List<Transaction> transactions,
  ) async {
    return await repository
        .insertTransactions(transactions)
        .fold(
          (left) {
            return Left(Failure(message: left.message));
          },
          (transactionTableData) {
            List<Transaction> transactions =
                transactionTableData.map((transaction) {
                  return Transaction(
                    id: transaction.id,
                    activity: transaction.activity,
                    completed: transaction.completed,
                    amount: transaction.amount,
                    date: transaction.date,
                  );
                }).toList()..sort((a, b) {
                  return DateFormat(dateFormat)
                      .parse(b.date)
                      .compareTo(DateFormat(dateFormat).parse(a.date));
                });
            return Right(transactions);
          },
        );
  }
}

class AddTransactionUseCase extends UseCase<Transaction, List<Transaction>> {
  final TransactionRepository repository;

  AddTransactionUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Transaction>>> execute(
    Transaction transaction,
  ) async {
    return await repository
        .insertTransaction(transaction)
        .fold(
          (left) {
            return Left(Failure(message: left.message));
          },
          (transactionTableData) {
            List<Transaction> transactions = transactionTableData.map((
              transaction,
            ) {
              return Transaction(
                id: transaction.id,
                activity: transaction.activity,
                completed: transaction.completed,
                amount: transaction.amount,
                date: transaction.date,
              );
            }).toList();
            return Right(transactions);
          },
        );
  }
}

class GetLocalTransactionsUseCase extends UseCaseNoParam<List<Transaction>> {
  final TransactionRepository repository;

  GetLocalTransactionsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Transaction>>> execute() async {
    return await repository.getTransactions().fold(
      (left) {
        return Left(Failure(message: left.message));
      },
      (transactionsTableData) {
        if (transactionsTableData.isEmpty) {
          return Left(
            Failure(message: Strings.transactionsEmpty, responseCode: 204),
          );
        }

        final transactions = transactionsTableData.map((transaction) {
          return Transaction(
            id: transaction.id,
            activity: transaction.activity,
            completed: transaction.completed,
            amount: transaction.amount,
            date: transaction.date,
          );
        }).toList();

        return Right(transactions);
      },
    );
  }
}

class DeleteTransactionsUseCase extends UseCaseNoParam<bool> {
  final TransactionRepository repository;

  DeleteTransactionsUseCase({required this.repository});

  @override
  Future<Either<Failure, bool>> execute() async {
    return await repository.clearTransactions();
  }
}
