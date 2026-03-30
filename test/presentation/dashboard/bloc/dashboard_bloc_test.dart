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
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:random_datetime/random_datetime.dart';
import 'package:random_datetime/random_dt_options.dart';

class MockGetUserUseUseCase extends Mock implements GetUserUseCase {}

class MockGetLocalTransactionsUseCase extends Mock
    implements GetLocalTransactionsUseCase {}

class MockGetTransactionsUseCase extends Mock
    implements GetTransactionsUseCase {}

void main() {
  late DashboardBloc dashboardBloc;
  late MockGetUserUseUseCase mockGetUserUseUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;
  late MockGetTransactionsUseCase mockGetTransactionsUseCase;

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
    mockGetUserUseUseCase = MockGetUserUseUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();
    mockGetTransactionsUseCase = MockGetTransactionsUseCase();

    dashboardBloc = DashboardBloc(
      getUserUseCase: mockGetUserUseUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
      getTransactionsUseCase: mockGetTransactionsUseCase,
    );
  });

  group('DashboardBloc', () {
    test(
      'initial state',
      () => () {
        final initialState = dashboardBloc.state;
        expect(initialState, DashboardInitial());
      },
    );

    // GetDashboardDetailsSuccess
    blocTest<DashboardBloc, DashboardState>(
      'emits [Loading, Success] when login and save succeed',
      build: () {
        when(
          () => mockGetUserUseUseCase.execute(),
        ).thenAnswer((_) async => Right(testUser));

        when(
          () => mockGetTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right([]));

        return DashboardBloc(
          getUserUseCase: mockGetUserUseUseCase,
          getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
          getTransactionsUseCase: mockGetTransactionsUseCase,
        );
      },
      act: (bloc) => bloc.add(DashboardDetailsRequested()),
      expect: () => [
        isA<DashboardDetailsLoading>(),
        isA<GetDashboardDetailsSuccess>(),
      ],
    );

    // GetDashboardDetailsSuccess
    blocTest<DashboardBloc, DashboardState>(
      'emits [Loading, Success] when fetching dashboard success',
      build: () {
        when(
          () => mockGetUserUseUseCase.execute(),
        ).thenAnswer((_) async => Right(testUser));

        when(
          () => mockGetTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right([]));

        return DashboardBloc(
          getUserUseCase: mockGetUserUseUseCase,
          getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
          getTransactionsUseCase: mockGetTransactionsUseCase,
        );
      },
      act: (bloc) => bloc.add(DashboardDetailsRequested()),
      expect: () => [
        isA<DashboardDetailsLoading>(),
        isA<GetDashboardDetailsSuccess>(),
      ],
    );

    // GetDashboardUserFailure
    blocTest<DashboardBloc, DashboardState>(
      'emits [Loading, GetUserFailure] when get user fails ',
      build: () {
        when(
          () => mockGetUserUseUseCase.execute(),
        ).thenAnswer((_) async => Left(Failure(message: Strings.unknownError)));

        when(
          () => mockGetTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right(transactions));

        when(
          () => mockGetLocalTransactionsUseCase.execute(),
        ).thenAnswer((_) async => Right([]));

        return DashboardBloc(
          getUserUseCase: mockGetUserUseUseCase,
          getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
          getTransactionsUseCase: mockGetTransactionsUseCase,
        );
      },
      act: (bloc) => bloc.add(DashboardDetailsRequested()),
      expect: () => [isA<DashboardDetailsLoading>(), isA<GetUserFailure>()],
    );
  });
}
