import 'package:either_dart/either.dart';
import 'package:maya_assessment_exam/data/models/todos/todo.dart';
import 'package:maya_assessment_exam/domain/entities/failure/failure.dart';

abstract class TransactionRepository {
  Future<Either<Failure, List<Todo>>> fetchTodos();
}
