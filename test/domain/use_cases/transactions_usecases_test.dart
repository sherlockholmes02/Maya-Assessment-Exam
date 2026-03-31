import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/data/models/todos/todo.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/repositories/transaction_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:mocktail/mocktail.dart';

class MockTransactionRepository extends Mock implements TransactionRepository {}

void main() {
  late MockTransactionRepository mockTransactionRepository;
  late GetTransactionsUseCase getTransactionsUseCase;
  late SaveTransactionsUseCase saveTransactionsUseCase;
  late AddTransactionUseCase addTransactionUseCase;
  late DeleteTransactionsUseCase deleteTransactionsUseCase;

  final inputTransactions = [
    Transaction(
      id: 1,
      activity: 'A',
      completed: true,
      amount: 100,
      date: DateFormat(dateFormat).format(DateTime(2025, 01, 01)),
    ),
    Transaction(
      id: 2,
      activity: 'B',
      completed: false,
      amount: 200,
      date: DateFormat(dateFormat).format(DateTime(2025, 01, 02)),
    ),
  ];

  // Simulate DB model (TransactionTableData or similar)
  final dbTransactions = [
    TransactionsTableData(
      id: 1,
      activity: 'A',
      completed: true,
      amount: 100,
      date: DateFormat(dateFormat).format(DateTime(2025, 01, 01)),
    ),
    TransactionsTableData(
      id: 2,
      activity: 'B',
      completed: false,
      amount: 200,
      date: DateFormat(dateFormat).format(DateTime(2025, 01, 02)),
    ),
  ];

  final todos = [
    Todo(userId: 100, id: 1, title: 'Money Sent', completed: true),
    Todo(userId: 200, id: 2, title: 'Money Sent', completed: true),
    Todo(userId: 300, id: 3, title: 'Money Sent', completed: true),
  ];

  setUp(() async {
    mockTransactionRepository = MockTransactionRepository();
    getTransactionsUseCase = GetTransactionsUseCase(
      repository: mockTransactionRepository,
    );
    saveTransactionsUseCase = SaveTransactionsUseCase(
      repository: mockTransactionRepository,
    );
    addTransactionUseCase = AddTransactionUseCase(
      repository: mockTransactionRepository,
    );
    deleteTransactionsUseCase = DeleteTransactionsUseCase(
      repository: mockTransactionRepository,
    );
  });

  test(
    'should return List<Transaction> when repository returns non-empty todos',
    () async {
      when(
        () => mockTransactionRepository.fetchTodos(),
      ).thenAnswer((_) async => Right(todos));

      final result = await getTransactionsUseCase.execute();

      expect(result.isRight, true);

      final transactions = result.right;

      expect(transactions.length, todos.length);

      expect(transactions[0].id, isNotNull);
      expect(transactions[0].activity, isNotEmpty);
      expect(transactions[0].amount, isNotNull);

      verify(() => mockTransactionRepository.fetchTodos()).called(1);
    },
  );

  test(
    'should return sorted mapped transactions when repository succeeds',
    () async {
      // arrange
      when(
        () => mockTransactionRepository.insertTransactions(inputTransactions),
      ).thenAnswer((_) async => Right(dbTransactions));

      // act
      final result = await saveTransactionsUseCase.execute(inputTransactions);

      // assert
      expect(result.isRight, true);

      final transactions = result.right;

      // verify mapping
      expect(transactions.length, dbTransactions.length);
      expect(transactions[0].activity, isNotNull);

      verify(
        () => mockTransactionRepository.insertTransactions(inputTransactions),
      ).called(1);
    },
  );

  test('should return mapped transactions when repository succeeds', () async {
    final transaction = Transaction(
      id: 1,
      activity: 'Money Sent',
      completed: true,
      amount: 100,
      date: DateFormat(dateFormat).format(DateTime(2025, 01, 01)),
    );
    // arrange
    when(
      () => mockTransactionRepository.insertTransaction(transaction),
    ).thenAnswer((_) async => Right(dbTransactions));

    // act
    final result = await addTransactionUseCase.execute(transaction);

    // assert
    expect(result.isRight, true);

    final transactions = result.right;

    expect(transactions.length, dbTransactions.length);

    // verify mapping
    expect(transactions[0].id, dbTransactions[0].id);
    expect(transactions[0].activity, dbTransactions[0].activity);
    expect(transactions[0].amount, dbTransactions[0].amount);
    expect(transactions[0].date, dbTransactions[0].date);

    verify(
      () => mockTransactionRepository.insertTransaction(transaction),
    ).called(1);
  });

  test(
    'should return true when repository clears transactions successfully',
    () async {
      // arrange
      when(
        () => mockTransactionRepository.clearTransactions(),
      ).thenAnswer((_) async => Right(true));

      // act
      final result = await deleteTransactionsUseCase.execute();

      // assert
      expect(result.isRight, true);
      expect(result.right, true);

      verify(() => mockTransactionRepository.clearTransactions()).called(1);
    },
  );
}
