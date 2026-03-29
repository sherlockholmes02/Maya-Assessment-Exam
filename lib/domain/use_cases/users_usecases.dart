import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/base_usecase.dart';

class SaveUserUseCase extends UseCase<User, User> {
  final UserRepository repository;

  SaveUserUseCase({required this.repository});

  @override
  Future<Either<Failure, User>> execute(User user) async {
    return await repository
        .insertUser(user)
        .fold(
          (left) {
            return Left(Failure(message: left.message));
          },
          (userTableData) {
            return Right(
              User(
                name: userTableData?.name ?? '',
                username: userTableData?.username ?? '',
                balance: userTableData?.balance ?? 0,
              ),
            );
          },
        );
  }
}

class UpdateUserUseCase extends UseCase<User, User> {
  final UserRepository repository;

  UpdateUserUseCase({required this.repository});

  @override
  Future<Either<Failure, User>> execute(User user) async {
    return await repository
        .updateUser(user)
        .fold(
          (left) {
            return Left(Failure(message: left.message));
          },
          (userTableData) {
            return Right(
              User(
                name: userTableData?.name ?? '',
                username: userTableData?.username ?? '',
                balance: userTableData?.balance ?? 0,
              ),
            );
          },
        );
  }
}

class GetUserUseCase extends UseCaseNoParam<User?> {
  final UserRepository repository;

  GetUserUseCase({required this.repository});

  @override
  Future<Either<Failure, User?>> execute() async {
    return await repository.getUser().fold(
      (left) {
        return Left(Failure(message: left.message));
      },
      (userTableData) {
        return Right(
          userTableData != null
              ? User(
                  name: userTableData.name,
                  username: userTableData.username,
                  balance: userTableData.balance,
                )
              : null,
        );
      },
    );
  }
}

class LogoutUserUseCase extends UseCaseNoParam<bool> {
  final UserRepository repository;

  LogoutUserUseCase({required this.repository});

  @override
  Future<Either<Failure, bool>> execute() async {
    return await repository.logoutUser();
  }
}
