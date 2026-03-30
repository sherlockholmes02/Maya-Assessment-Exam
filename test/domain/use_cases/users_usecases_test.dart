import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:mocktail/mocktail.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository mockUserRepository;
  late SaveUserUseCase saveUserUseCase;
  late UpdateUserUseCase updateUserUseCase;
  late GetUserUseCase getUserUseCase;
  late LogoutUserUseCase logoutUserUseCase;

  final testUser = User(
    username: 'davedecastro',
    name: 'Darryl Dave de Castro',
    balance: 500,
  );

  setUp(() async {
    mockUserRepository = MockUserRepository();
    saveUserUseCase = SaveUserUseCase(repository: mockUserRepository);
    updateUserUseCase = UpdateUserUseCase(repository: mockUserRepository);
    getUserUseCase = GetUserUseCase(repository: mockUserRepository);
    logoutUserUseCase = LogoutUserUseCase(repository: mockUserRepository);
  });

  test('should save user locally', () async {
    when(() => mockUserRepository.insertUser(testUser)).thenAnswer(
      (_) async => Right(
        UsersTableData(
          username: testUser.username,
          name: testUser.name,
          balance: testUser.balance,
        ),
      ),
    );

    final result = await saveUserUseCase.execute(testUser);
    expect(result, Right(testUser));
    verify(() => mockUserRepository.insertUser(testUser));
    verifyNoMoreInteractions(mockUserRepository);
  });

  test('should update user locally', () async {
    when(() => mockUserRepository.updateUser(testUser)).thenAnswer(
      (_) async => Right(
        UsersTableData(
          username: testUser.username,
          name: testUser.name,
          balance: testUser.balance,
        ),
      ),
    );

    final result = await updateUserUseCase.execute(testUser);
    expect(result, Right(testUser));
    verify(() => mockUserRepository.updateUser(testUser));
    verifyNoMoreInteractions(mockUserRepository);
  });

  test('should get user', () async {
    when(() => mockUserRepository.getUser()).thenAnswer(
      (_) async => Right(
        UsersTableData(
          username: testUser.username,
          name: testUser.name,
          balance: testUser.balance,
        ),
      ),
    );

    final result = await getUserUseCase.execute();
    expect(result, Right(testUser));
    verify(() => mockUserRepository.getUser());
    verifyNoMoreInteractions(mockUserRepository);
  });

  test('should logout user', () async {
    when(
      () => mockUserRepository.logoutUser(),
    ).thenAnswer((_) async => Right(true));

    final result = await logoutUserUseCase.execute();
    expect(result, Right(true));
    verify(() => mockUserRepository.logoutUser());
    verifyNoMoreInteractions(mockUserRepository);
  });
}
