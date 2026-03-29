import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> login(String username, String password);
  Future<Either<Failure, UsersTableData?>> insertUser(User user);
  Future<Either<Failure, UsersTableData?>> updateUser(User user);
  Future<Either<Failure, UsersTableData?>> getUser();
  Future<Either<Failure, bool>> logoutUser();
}
