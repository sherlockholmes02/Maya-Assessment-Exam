import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart' show getIt;
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:maya_assessment_exam/presentation/dashboard/dashboard_page.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:maya_assessment_exam/presentation/widgets/secondary_button.dart';
import 'package:mocktail/mocktail.dart';
import 'package:random_datetime/random_datetime.dart';
import 'package:random_datetime/random_dt_options.dart';

class MockGetUserUseUseCase extends Mock implements GetUserUseCase {}

class MockGetLocalTransactionsUseCase extends Mock
    implements GetLocalTransactionsUseCase {}

class MockGetTransactionsUseCase extends Mock
    implements GetTransactionsUseCase {}

class MockLogoutUserUseCase extends Mock implements LogoutUserUseCase {}

class MockDeleteTransactionsUseCase extends Mock
    implements DeleteTransactionsUseCase {}

void main() {
  late DashboardBloc dashboardBloc;
  late MockGetUserUseUseCase mockGetUserUseUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;
  late MockGetTransactionsUseCase mockGetTransactionsUseCase;
  late MockLogoutUserUseCase mockLogoutUserUseCase;
  late MockDeleteTransactionsUseCase mockDeleteTransactionsUseCase;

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

  setUpAll(() {
    getIt.registerFactory<GetUserUseCase>(() => mockGetUserUseUseCase);
    getIt.registerFactory<GetLocalTransactionsUseCase>(
      () => mockGetLocalTransactionsUseCase,
    );
    getIt.registerFactory<GetTransactionsUseCase>(
      () => mockGetTransactionsUseCase,
    );
    getIt.registerFactory<LogoutUserUseCase>(() => mockLogoutUserUseCase);
    getIt.registerFactory<DeleteTransactionsUseCase>(
      () => mockDeleteTransactionsUseCase,
    );
  });

  setUp(() {
    getIt.reset();

    mockGetUserUseUseCase = MockGetUserUseUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();
    mockGetTransactionsUseCase = MockGetTransactionsUseCase();
    mockLogoutUserUseCase = MockLogoutUserUseCase();
    mockDeleteTransactionsUseCase = MockDeleteTransactionsUseCase();

    dashboardBloc = DashboardBloc(
      getUserUseCase: mockGetUserUseUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
      getTransactionsUseCase: mockGetTransactionsUseCase,
    );
  });

  testWidgets('Dashboard should render correctly', (WidgetTester tester) async {
    when(
      () => mockGetUserUseUseCase.execute(),
    ).thenAnswer((_) async => Right(testUser));

    when(
      () => mockGetTransactionsUseCase.execute(),
    ).thenAnswer((_) async => Right(transactions));

    when(
      () => mockGetLocalTransactionsUseCase.execute(),
    ).thenAnswer((_) async => Right([]));

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: dashboardBloc,
          child: DashboardPage(user: testUser),
        ),
      ),
    );

    // Header
    expect(find.widgetWithText(AppHeader, Strings.welcomeBack), findsOneWidget);
    expect(find.widgetWithText(AppHeader, testUser.name), findsOneWidget);
    expect(find.widgetWithIcon(AppHeader, Icons.logout), findsOneWidget);
    expect(
      find.widgetWithIcon(AppHeader, Icons.wallet_rounded),
      findsOneWidget,
    );

    // Wallet Card
    expect(find.widgetWithText(AppCard, Strings.walletBalance), findsOneWidget);
    expect(
      find.widgetWithText(AppCard, '₱${testUser.balance.toStringAsFixed(2)}'),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(AppCard, Strings.philippinePeso),
      findsOneWidget,
    );
    expect(find.widgetWithIcon(AppCard, Icons.visibility), findsOneWidget);
    await tester.tap(find.widgetWithIcon(IconButton, Icons.visibility));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppCard, '₱*****'), findsOneWidget);

    // Send Money
    expect(
      find.widgetWithText(PrimaryButton, Strings.sendMoney),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(SecondaryButton, Strings.viewTransactions),
      findsOneWidget,
    );

    // Recent Activity
    expect(
      find.widgetWithText(AppCard, Strings.recentActivity),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(AppCard, transactions[0].activity),
      findsOneWidget,
    );
  });
}
