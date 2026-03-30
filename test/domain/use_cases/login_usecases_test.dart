import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/data/models/login_param/login_param.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:mocktail/mocktail.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository mockUserRepository;
  late LoginUsecase loginUsecase;

  final testUser = User(
    username: 'davedecastro',
    name: 'Darryl Dave de Castro',
    balance: 500,
  );

  setUp(() async {
    mockUserRepository = MockUserRepository();
    loginUsecase = LoginUsecase(repository: mockUserRepository);
  });

  test('should login successfully', () async {
    when(
      () => mockUserRepository.login('davedecastro', 'Password123'),
    ).thenAnswer((_) async => Right(testUser));

    final result = await loginUsecase.execute(
      LoginParam(username: 'davedecastro', password: 'Password123'),
    );
    expect(result, Right(testUser));
    verify(() => mockUserRepository.login('davedecastro', 'Password123'));
    verifyNoMoreInteractions(mockUserRepository);
  });

  test('should login fail', () async {
    when(
      () => mockUserRepository.login('tonystark', 'Password123'),
    ).thenAnswer((_) async => Left(Failure(message: Strings.loginErrorFields)));

    final result = await loginUsecase.execute(
      LoginParam(username: 'tonystark', password: 'Password123'),
    );
    expect(result, Left(Failure(message: Strings.loginErrorFields)));
    verify(() => mockUserRepository.login('tonystark', 'Password123'));
    verifyNoMoreInteractions(mockUserRepository);
  });
}
