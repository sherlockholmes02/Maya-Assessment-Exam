import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> login(String username, String password);
}
