import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/data/models/todos/todo.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';

abstract class TransactionRepository {
  Future<Either<Failure, List<Todo>>> fetchTodos();
  Future<Either<Failure, List<TransactionsTableData>>> insertTransactions(
    List<Transaction> transactions,
  );
  Future<Either<Failure, List<TransactionsTableData>>> insertTransaction(
    Transaction transactions,
  );
  Future<Either<Failure, List<TransactionsTableData>>> getTransactions();
  Future<Either<Failure, bool>> clearTransactions();
}
