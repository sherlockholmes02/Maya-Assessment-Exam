import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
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
}
