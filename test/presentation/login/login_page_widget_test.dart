import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maya_assessment_exam/core/di/di_domain.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_bloc.dart';
import 'package:maya_assessment_exam/presentation/login/login_page.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginUsecase extends Mock implements LoginUsecase {}

class MockSaveUserUseCase extends Mock implements SaveUserUseCase {}

class MockGetUserUseCase extends Mock implements GetUserUseCase {}

void main() {
  late LoginBloc loginBloc;
  late MockLoginUsecase mockLoginUsecase;
  late MockSaveUserUseCase mockSaveUserUseCase;
  late MockGetUserUseCase mockGetUserUseCase;

  setUpAll(() {
    getIt.registerFactory<LoginUsecase>(() => mockLoginUsecase);
    getIt.registerFactory<SaveUserUseCase>(() => mockSaveUserUseCase);
    getIt.registerFactory<GetUserUseCase>(() => mockGetUserUseCase);
  });

  setUp(() {
    mockLoginUsecase = MockLoginUsecase();
    mockSaveUserUseCase = MockSaveUserUseCase();
    mockGetUserUseCase = MockGetUserUseCase();

    loginBloc = LoginBloc(
      loginUsecase: mockLoginUsecase,
      saveUserUseCase: mockSaveUserUseCase,
      getUserUseCase: mockGetUserUseCase,
    );
  });

  testWidgets('LoginPage should render correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(value: loginBloc, child: const LoginPage()),
      ),
    );

    // Find items on the page
    expect(find.text(Strings.appName), findsOneWidget);
    expect(find.text(Strings.signInToYourAccount), findsOneWidget);
    expect(find.widgetWithText(AppTextField, Strings.username), findsOneWidget);
    expect(find.widgetWithText(AppTextField, Strings.password), findsOneWidget);
    final signInButton = find.widgetWithText(PrimaryButton, Strings.signIn);
    await tester.tap(signInButton);
    // expect(find.text(Strings.username), findsOneWidget);
  });
}
