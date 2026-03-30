import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_bloc.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_event.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/transaction_history_page.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/app_header.dart';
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

class MockLogoutUserUseCase extends Mock implements LogoutUserUseCase {}

class MockDeleteTransactionsUseCase extends Mock
    implements DeleteTransactionsUseCase {}

void main() {
  late TransactionHistoryBloc transactionHistoryBloc;
  late MockGetTransactionsUseCase mockGetTransactionsUseCase;
  late MockSaveTransactionsUseCase mockSaveTransactionsUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;
  late MockInternetConnection mockInternetConnection;
  late MockLogoutUserUseCase mockLogoutUserUseCase;
  late MockDeleteTransactionsUseCase mockDeleteTransactionsUseCase;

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

  setUpAll(() {
    getIt.registerFactory<GetTransactionsUseCase>(
      () => mockGetTransactionsUseCase,
    );
    getIt.registerFactory<SaveTransactionsUseCase>(
      () => mockSaveTransactionsUseCase,
    );
    getIt.registerFactory<GetLocalTransactionsUseCase>(
      () => mockGetLocalTransactionsUseCase,
    );
    getIt.registerFactory<InternetConnection>(() => mockInternetConnection);
    getIt.registerFactory<LogoutUserUseCase>(() => mockLogoutUserUseCase);
    getIt.registerFactory<DeleteTransactionsUseCase>(
      () => mockDeleteTransactionsUseCase,
    );
  });

  setUp(() {
    mockGetTransactionsUseCase = MockGetTransactionsUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();
    mockSaveTransactionsUseCase = MockSaveTransactionsUseCase();
    mockInternetConnection = MockInternetConnection();
    mockLogoutUserUseCase = MockLogoutUserUseCase();
    mockDeleteTransactionsUseCase = MockDeleteTransactionsUseCase();

    transactionHistoryBloc = TransactionHistoryBloc(
      saveTransactionsUseCase: mockSaveTransactionsUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
      getTransactionsUseCase: mockGetTransactionsUseCase,
      internetConnection: mockInternetConnection,
    );
  });

  testWidgets('Transaction History page should render correctly', (
    WidgetTester tester,
  ) async {
    when(
      () => mockInternetConnection.hasInternetAccess,
    ).thenAnswer((_) async => true);

    when(
      () => mockGetTransactionsUseCase.execute(),
    ).thenAnswer((_) async => Right(transactions));

    when(
      () => mockSaveTransactionsUseCase.execute(transactions),
    ).thenAnswer((_) async => Right(transactions));

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: transactionHistoryBloc,
          child: TransactionHistoryPage(),
        ),
      ),
    );

    transactionHistoryBloc.add(GetTransactionHistoryRequested());

    await tester.pumpAndSettle();

    // Header
    expect(
      find.widgetWithText(AppHeader, Strings.transactionHistory),
      findsOneWidget,
    );
    expect(find.widgetWithIcon(AppHeader, Icons.arrow_back), findsOneWidget);
    expect(find.widgetWithIcon(AppHeader, Icons.logout), findsOneWidget);

    // Cards
    expect(find.widgetWithIcon(AppCard, Icons.arrow_outward), findsWidgets);
    expect(
      find.widgetWithText(AppCard, transactions[0].activity),
      findsWidgets,
    );
    expect(
      find.widgetWithText(
        AppCard,
        "-₱${transactions[0].amount.toStringAsFixed(2)}",
      ),
      findsWidgets,
    );

    // Summary
    expect(find.text(Strings.summary), findsOneWidget);
    expect(find.text(Strings.totalTransactions), findsOneWidget);

    double total = 0;
    for (var t in transactions) {
      if (t.completed) {
        total += t.amount;
      }
    }
    expect(find.text(Strings.totalSent), findsOneWidget);
    expect(find.text(transactions.length.toString()), findsOneWidget);
    expect(find.text("-₱${total.toStringAsFixed(2)}"), findsOneWidget);
  });
}
