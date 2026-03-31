import 'package:bloc_test/bloc_test.dart';
import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_bloc.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_event.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:random_datetime/random_datetime.dart';
import 'package:random_datetime/random_dt_options.dart';

class MockGetUserUseCase extends Mock implements GetUserUseCase {}

class MockUpdateUserUseCase extends Mock implements UpdateUserUseCase {}

class MockAddTransactionUseCase extends Mock implements AddTransactionUseCase {}

class MockGetLocalTransactionsUseCase extends Mock
    implements GetLocalTransactionsUseCase {}

void main() {
  late SendMoneyBloc sendMoneyBloc;
  late MockGetUserUseCase mockGetUserUseCase;
  late MockUpdateUserUseCase mockUpdateUserUseCase;
  late MockAddTransactionUseCase mockAddTransactionUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;

  final testUser = User(
    username: 'davedecastro',
    name: 'Darryl Dave de Castro',
    balance: 500,
  );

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
    mockGetUserUseCase = MockGetUserUseCase();
    mockUpdateUserUseCase = MockUpdateUserUseCase();
    mockAddTransactionUseCase = MockAddTransactionUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();

    sendMoneyBloc = SendMoneyBloc(
      getUserUseCase: mockGetUserUseCase,
      updateUserUseCase: mockUpdateUserUseCase,
      addTransactionUseCase: mockAddTransactionUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
    );
  });

  setUpAll(() {
    registerFallbackValue(testUser);
    registerFallbackValue(transactions);
    registerFallbackValue(
      Transaction(
        id: transactions.length + 1,
        activity: 'Money Sent',
        completed: true,
        amount: 200,
        date: DateFormat(dateFormat).format(DateTime.now()),
      ),
    );
  });

  group('SendMoneyBloc', () {
    test(
      'initial state',
      () => () {
        final initialState = sendMoneyBloc.state;
        expect(initialState, SendMoneyInitial());
      },
    );

    blocTest<SendMoneyBloc, SendMoneyState>(
      'emits [SendMoneyLoading, GetUserSuccess] when get user success',
      build: () {
        when(
          () => mockGetUserUseCase.execute(),
        ).thenAnswer((_) async => Right(testUser));

        return sendMoneyBloc;
      },
      act: (bloc) => bloc.add(GetUserRequested()),
      expect: () => [isA<SendMoneyLoading>(), isA<GetUserSuccess>()],
    );

    blocTest<SendMoneyBloc, SendMoneyState>(
      'emits [SendMoneyLoading, GetUserFailure] when get user failed',
      build: () {
        when(
          () => mockGetUserUseCase.execute(),
        ).thenAnswer((_) async => Right(null));

        return sendMoneyBloc;
      },
      act: (bloc) => bloc.add(GetUserRequested()),
      expect: () => [isA<SendMoneyLoading>(), isA<GetUserFailure>()],
    );

    blocTest<SendMoneyBloc, SendMoneyState>(
      'emits [SendMoneyLoading, SendMoneySuccess] when send money success',
      build: () {
        final user = testUser.copyWith(balance: testUser.balance - 200);
        when(
          () => mockUpdateUserUseCase.execute(user),
        ).thenAnswer((_) async => Right(user));

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        when(
          () => mockAddTransactionUseCase.execute(any()),
        ).thenAnswer((_) async => Right(transactions));

        return sendMoneyBloc;
      },
      act: (bloc) => bloc.add(SendMoneyRequested(user: testUser, balance: 200)),
      expect: () => [isA<SendMoneyLoading>(), isA<SendMoneySuccess>()],
    );

    blocTest<SendMoneyBloc, SendMoneyState>(
      'emits [SendMoneyLoading, SendMoneyFailure] when send money failed',
      build: () {
        final user = testUser.copyWith(balance: testUser.balance - 200);
        when(
          () => mockUpdateUserUseCase.execute(user),
        ).thenAnswer((_) async => Right(user));

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Left(Failure(message: Strings.unknownError)));

        when(
          () => mockAddTransactionUseCase.execute(any()),
        ).thenAnswer((_) async => Right(transactions));

        return sendMoneyBloc;
      },
      act: (bloc) => bloc.add(SendMoneyRequested(user: testUser, balance: 200)),
      expect: () => [isA<SendMoneyLoading>(), isA<SendMoneyFailure>()],
    );

    blocTest<SendMoneyBloc, SendMoneyState>(
      'emits [SendMoneyLoading, SendMoneyFailure] when send money empty transactions but success',
      build: () {
        final user = testUser.copyWith(balance: testUser.balance - 200);
        when(
          () => mockUpdateUserUseCase.execute(user),
        ).thenAnswer((_) async => Right(user));

        when(() => mockGetLocalTransactionsUseCase.execute()).thenAnswer(
          (_) async => Left(
            Failure(message: Strings.transactionsEmpty, responseCode: 204),
          ),
        );

        when(
          () => mockAddTransactionUseCase.execute(any()),
        ).thenAnswer((_) async => Right([]));

        return sendMoneyBloc;
      },
      act: (bloc) => bloc.add(SendMoneyRequested(user: testUser, balance: 200)),
      expect: () => [isA<SendMoneyLoading>(), isA<SendMoneySuccess>()],
    );
  });
}
