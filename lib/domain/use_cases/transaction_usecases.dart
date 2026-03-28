import 'package:either_dart/either.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/repositories/transaction_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/base_usecase.dart';

import '../entities/failure/failure.dart';
import 'package:random_date/random_date.dart';

const String dateFormat = "MMMM d, yyyy";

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
                activity: todo.title ?? '',
                completed: todo.completed == true,
                amount: todo.id ?? 0.0,
                date: DateFormat(
                  dateFormat,
                ).format(RandomDate.withRange(2025, 2025).random()),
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
