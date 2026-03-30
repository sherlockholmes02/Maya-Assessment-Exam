import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/data/models/login_param/login_param.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_bloc.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_event.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_state.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginUsecase extends Mock implements LoginUsecase {}

class MockSaveUserUseCase extends Mock implements SaveUserUseCase {}

class MockGetUserUseCase extends Mock implements GetUserUseCase {}

void main() {
  late LoginBloc loginBloc;
  late MockLoginUsecase mockLoginUsecase;
  late MockSaveUserUseCase mockSaveUserUseCase;
  late MockGetUserUseCase mockGetUserUseCase;

  final loginParam = LoginParam(
    username: 'davedecastro',
    password: 'Password123',
  );

  final testUser = User(
    username: 'davedecastro',
    name: 'Darryl Dave de Castro',
    balance: 500,
  );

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

  setUpAll(() {
    registerFallbackValue(loginParam);
    registerFallbackValue(testUser);
  });

  group('LoginBloc', () {
    test(
      'initial state',
      () => () {
        final initialState = loginBloc.state;
        expect(initialState, LoginInitial());
      },
    );

    // LoginSuccess
    blocTest<LoginBloc, LoginState>(
      'emits [Loading, Success] when login and save succeed',
      build: () {
        when(
          () => mockLoginUsecase.execute(any()),
        ).thenAnswer((_) async => Right(testUser));

        when(
          () => mockSaveUserUseCase.execute(any()),
        ).thenAnswer((_) async => Right(testUser));

        return LoginBloc(
          loginUsecase: mockLoginUsecase,
          saveUserUseCase: mockSaveUserUseCase,
          getUserUseCase: mockGetUserUseCase,
        );
      },
      act: (bloc) => bloc.add(LoginRequested(loginParam: loginParam)),
      expect: () => [isA<LoginLoading>(), isA<LoginSuccess>()],
    );

    // LoginFailure
    blocTest<LoginBloc, LoginState>(
      'emits [Loading, Failure] when login and save succeed',
      build: () {
        when(() => mockLoginUsecase.execute(any())).thenAnswer(
          (_) async => Left(Failure(message: Strings.loginErrorFields)),
        );

        when(
          () => mockSaveUserUseCase.execute(any()),
        ).thenAnswer((_) async => Right(testUser));

        return LoginBloc(
          loginUsecase: mockLoginUsecase,
          saveUserUseCase: mockSaveUserUseCase,
          getUserUseCase: mockGetUserUseCase,
        );
      },
      act: (bloc) => bloc.add(LoginRequested(loginParam: loginParam)),
      expect: () => [isA<LoginLoading>(), isA<LoginFailure>()],
    );

    // LoginFailure saveUserUseCase
    blocTest<LoginBloc, LoginState>(
      'emits [Loading, Failure] when login and save succeed',
      build: () {
        when(() => mockLoginUsecase.execute(any())).thenAnswer(
          (_) async => Left(Failure(message: Strings.loginErrorFields)),
        );

        when(() => mockSaveUserUseCase.execute(any())).thenAnswer(
          (_) async => Left(Failure(message: Strings.loginErrorFields)),
        );

        return LoginBloc(
          loginUsecase: mockLoginUsecase,
          saveUserUseCase: mockSaveUserUseCase,
          getUserUseCase: mockGetUserUseCase,
        );
      },
      act: (bloc) => bloc.add(LoginRequested(loginParam: loginParam)),
      expect: () => [isA<LoginLoading>(), isA<LoginFailure>()],
    );

    // GetUserRequested Success
    blocTest<LoginBloc, LoginState>(
      'emits [Loading, Success] when user exists',
      build: () {
        when(
          () => mockGetUserUseCase.execute(),
        ).thenAnswer((_) async => Right(testUser));

        return LoginBloc(
          loginUsecase: mockLoginUsecase,
          saveUserUseCase: mockSaveUserUseCase,
          getUserUseCase: mockGetUserUseCase,
        );
      },
      act: (bloc) => bloc.add(GetUserRequested()),
      expect: () => [isA<LoginSuccess>()],
    );

    // GetUserRequested User does not exist
    blocTest<LoginBloc, LoginState>(
      'emits [Loading, Success] when no user exists',
      build: () {
        when(
          () => mockGetUserUseCase.execute(),
        ).thenAnswer((_) async => Right(null));

        return LoginBloc(
          loginUsecase: mockLoginUsecase,
          saveUserUseCase: mockSaveUserUseCase,
          getUserUseCase: mockGetUserUseCase,
        );
      },
      act: (bloc) => bloc.add(GetUserRequested()),
      expect: () => [],
    );
  });
}
