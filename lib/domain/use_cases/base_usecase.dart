import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';

abstract class UseCase<P, R> {
  Future<Either<Failure, R>> execute(P param);
}

abstract class UseCaseNoParam<R> {
  Future<Either<Failure, R>> execute();
}
