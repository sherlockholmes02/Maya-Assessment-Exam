import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/data/models/login_param/login_param.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/base_usecase.dart';

class LoginUsecase extends UseCase<LoginParam, User> {
  final UserRepository repository;

  LoginUsecase({required this.repository});

  @override
  Future<Either<Failure, User>> execute(LoginParam loginParam) async {
    return await repository.login(loginParam.username, loginParam.password);
  }
}
