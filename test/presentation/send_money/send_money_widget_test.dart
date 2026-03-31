import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider;
import 'package:flutter_test/flutter_test.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_bloc.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_event.dart';
import 'package:maya_assessment_exam/presentation/send_money/send_money_page.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/app_header.dart'
    show AppHeader;
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:mocktail/mocktail.dart';

class MockGetUserUseCase extends Mock implements GetUserUseCase {}

class MockUpdateUserUseCase extends Mock implements UpdateUserUseCase {}

class MockAddTransactionUseCase extends Mock implements AddTransactionUseCase {}

class MockGetLocalTransactionsUseCase extends Mock
    implements GetLocalTransactionsUseCase {}

class MockLogoutUserUseCase extends Mock implements LogoutUserUseCase {}

class MockDeleteTransactionsUseCase extends Mock
    implements DeleteTransactionsUseCase {}

void main() {
  late SendMoneyBloc sendMoneyBloc;
  late MockGetUserUseCase mockGetUserUseCase;
  late MockUpdateUserUseCase mockUpdateUserUseCase;
  late MockAddTransactionUseCase mockAddTransactionUseCase;
  late MockGetLocalTransactionsUseCase mockGetLocalTransactionsUseCase;
  late MockLogoutUserUseCase mockLogoutUserUseCase;
  late MockDeleteTransactionsUseCase mockDeleteTransactionsUseCase;

  final testUser = User(
    username: 'davedecastro',
    name: 'Darryl Dave de Castro',
    balance: 500,
  );

  setUpAll(() {
    getIt.registerFactory<GetUserUseCase>(() => mockGetUserUseCase);
    getIt.registerFactory<UpdateUserUseCase>(() => mockUpdateUserUseCase);
    getIt.registerFactory<AddTransactionUseCase>(
      () => mockAddTransactionUseCase,
    );
    getIt.registerFactory<GetLocalTransactionsUseCase>(
      () => mockGetLocalTransactionsUseCase,
    );
    getIt.registerFactory<LogoutUserUseCase>(() => mockLogoutUserUseCase);
    getIt.registerFactory<DeleteTransactionsUseCase>(
      () => mockDeleteTransactionsUseCase,
    );
  });

  setUp(() {
    mockGetUserUseCase = MockGetUserUseCase();
    mockUpdateUserUseCase = MockUpdateUserUseCase();
    mockAddTransactionUseCase = MockAddTransactionUseCase();
    mockGetLocalTransactionsUseCase = MockGetLocalTransactionsUseCase();
    mockLogoutUserUseCase = MockLogoutUserUseCase();
    mockDeleteTransactionsUseCase = MockDeleteTransactionsUseCase();

    sendMoneyBloc = SendMoneyBloc(
      getUserUseCase: mockGetUserUseCase,
      updateUserUseCase: mockUpdateUserUseCase,
      addTransactionUseCase: mockAddTransactionUseCase,
      getLocalTransactionsUseCase: mockGetLocalTransactionsUseCase,
    );
  });

  testWidgets('Send Money screen should render correctly', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: sendMoneyBloc,
          child: const SendMoneyPage(),
        ),
      ),
    );

    // sendMoneyBloc.add(GetUserRequested());

    // await tester.pumpAndSettle();

    // Header
    expect(find.widgetWithText(AppHeader, Strings.sendMoney), findsOneWidget);
    expect(find.widgetWithIcon(AppHeader, Icons.arrow_back), findsOneWidget);
    expect(find.widgetWithIcon(AppHeader, Icons.logout), findsOneWidget);

    // Available Balance
    expect(
      find.widgetWithText(AppCard, Strings.availableBalance),
      findsOneWidget,
    );

    // Amount to send
    expect(
      find.widgetWithText(AppTextField, Strings.amountToSend),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(AppCard, Strings.enterTheAmountInPHP),
      findsOneWidget,
    );
    expect(find.widgetWithText(PrimaryButton, Strings.submit), findsOneWidget);
  });
}
