import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:logger/logger.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/core/database/daos/transaction/transaction_dao.dart';
import 'package:maya_assessment_exam/core/di/di_domain.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/network/api_client.dart';
import 'package:maya_assessment_exam/data/models/todos/todo.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  ApiClient get apiClient => getIt<ApiClient>();
  TransactionDao get _transactionDao => getIt<TransactionDao>();
  @override
  Future<Either<Failure, List<Todo>>> fetchTodos() async {
    try {
      var logger = Logger();
      final response = await apiClient.dio.get(
        'todos',
        // This is to force app to act like a browser and access the API
        options: Options(
          headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
        ),
      );

      if (response.data == null) throw Failure(message: Strings.unknownError);

      final data = response.data ?? [];
      logger.d('data: $data');

      final todos = (data as List)
          .map((json) => Todo.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(todos);
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionsTableData>>> insertTransactions(
    List<Transaction> transactions,
  ) async {
    try {
      await _transactionDao.insertMultipleEntries(transactions);
      return Right(await _transactionDao.getTransactions());
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionsTableData>>> getTransactions() async {
    try {
      final transactions = await _transactionDao.getTransactions();
      return Right(transactions);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> clearTransactions() async {
    try {
      await _transactionDao.deleteTransactions();
      return Right(true);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionsTableData>>> insertTransaction(
    Transaction transaction,
  ) async {
    try {
      await _transactionDao.insert(transaction);
      return Right(await _transactionDao.getTransactions());
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
