import 'package:bloc_test/bloc_test.dart';
import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_bloc.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_event.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:random_datetime/random_datetime.dart';
import 'package:random_datetime/random_dt_options.dart';

class MockGetTransactionsUseCase extends Mock
    implements GetTransactionsUseCase {}

class MockSaveTransactionsUseCase extends Mock
    implements SaveTransactionsUseCase {}

class MockGetLocalTransactionsUseCase extends Mock
    implements GetLocalTransactionsUseCase {}

class MockInternetConnection extends Mock implements InternetConnection {}

void main() {
  late TransactionHistoryBloc transactionHistoryBloc;
  late MockGetTransactionsUseCase mockGetTransactionsUseCase;
  late MockSaveTransactionsUseCase mockSaveTransactionsUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;
  late MockInternetConnection mockInternetConnection;

  List<Transaction> transactions = [
    Transaction(
      id: 1,
      activity: 'Money Sent',
      completed: true,
      amount: 20,
      date: DateFormat(dateFormat).format(
        RandomDateTime(
          options: RandomDTOptions(
            startYear: 2024,
            endYear: 2025,
            allowPastDates: true,
          ),
        ).random(),
      ),
    ),
    Transaction(
      id: 2,
      activity: 'Money Sent',
      completed: true,
      amount: 40,
      date: DateFormat(dateFormat).format(
        RandomDateTime(
          options: RandomDTOptions(
            startYear: 2024,
            endYear: 2025,
            allowPastDates: true,
          ),
        ).random(),
      ),
    ),
    Transaction(
      id: 3,
      activity: 'Money Sent',
      completed: true,
      amount: 60,
      date: DateFormat(dateFormat).format(
        RandomDateTime(
          options: RandomDTOptions(
            startYear: 2024,
            endYear: 2025,
            allowPastDates: true,
          ),
        ).random(),
      ),
    ),
  ];

  setUp(() {
    mockGetTransactionsUseCase = MockGetTransactionsUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();
    mockSaveTransactionsUseCase = MockSaveTransactionsUseCase();
    mockInternetConnection = MockInternetConnection();

    transactionHistoryBloc = TransactionHistoryBloc(
      saveTransactionsUseCase: mockSaveTransactionsUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
      getTransactionsUseCase: mockGetTransactionsUseCase,
      internetConnection: mockInternetConnection,
    );
  });

  group('TransactionHistoryBloc', () {
    test(
      'initial state',
      () => () {
        final initialState = transactionHistoryBloc.state;
        expect(initialState, TransactionHistoryInitial());
      },
    );

    // GetTransactionHistorySucccess
    blocTest<TransactionHistoryBloc, TransactionHistoryState>(
      'emits [TransactionHistoryLoading, GetTransactionHistorySucccess] when online and succeed',
      build: () {
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => true);

        when(
          () => mockGetTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        when(
          () => mockSaveTransactionsUseCase.execute(transactions),
        ).thenAnswer((_) async => Right(transactions));

        return transactionHistoryBloc;
      },
      act: (bloc) => bloc.add(GetTransactionHistoryRequested()),
      expect: () => [
        isA<TransactionHistoryLoading>(),
        isA<GetTransactionHistorySucccess>(),
      ],
    );

    blocTest<TransactionHistoryBloc, TransactionHistoryState>(
      'emits [TransactionHistoryLoading, GetTransactionHistorySucccess] when online fail',
      build: () {
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => true);

        when(
          () => mockGetTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Left(Failure(message: Strings.unknownError)));

        when(
          () => mockSaveTransactionsUseCase.execute(transactions),
        ).thenAnswer((_) async => Right(transactions));

        return transactionHistoryBloc;
      },
      act: (bloc) => bloc.add(GetTransactionHistoryRequested()),
      expect: () => [
        isA<TransactionHistoryLoading>(),
        isA<GetTransactionHistoryFailure>(),
      ],
    );

    blocTest<TransactionHistoryBloc, TransactionHistoryState>(
      'emits [TransactionHistoryLoading, GetTransactionHistorySucccess] when offline succeed',
      build: () {
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => false);

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        return transactionHistoryBloc;
      },
      act: (bloc) => bloc.add(GetTransactionHistoryRequested()),
      expect: () => [
        isA<TransactionHistoryLoading>(),
        isA<GetTransactionHistorySucccess>(),
      ],
    );

    blocTest<TransactionHistoryBloc, TransactionHistoryState>(
      'emits [TransactionHistoryLoading, GetTransactionHistorySucccess] when offline succeed',
      build: () {
        when(
          () => mockInternetConnection.hasInternetAccess,
        ).thenAnswer((_) async => false);

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Left(Failure(message: Strings.unknownError)));

        return transactionHistoryBloc;
      },
      act: (bloc) => bloc.add(GetTransactionHistoryRequested()),
      expect: () => [
        isA<TransactionHistoryLoading>(),
        isA<GetTransactionHistoryFailure>(),
      ],
    );
  });
}
