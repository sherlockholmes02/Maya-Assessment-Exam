import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/core/database/daos/user/users_dao.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserDao get _userDao => getIt<UserDao>();

  @override
  Future<Either<Failure, User>> login(String username, String password) async {
    await Future.delayed(Duration(seconds: 3));
    if (username == "davedecastro" && password == "Password123") {
      return Right(
        User(username: username, name: "Darryl Dave de Castro", balance: 500),
      );
    }
    return Left(Failure(message: Strings.loginErrorFields, responseCode: 401));
  }

  @override
  Future<Either<Failure, UsersTableData?>> getUser() async {
    try {
      final user = await _userDao.getUser();
      return Right(user);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UsersTableData?>> insertUser(User user) async {
    try {
      await _userDao.insert(user);
      return Right(await _userDao.getUser());
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> logoutUser() async {
    try {
      await _userDao.deleteUser();
      return Right(true);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UsersTableData?>> updateUser(User user) async {
    try {
      await _userDao.updateUser(user);
      return Right(await _userDao.getUser());
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
