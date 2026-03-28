import 'package:get_it/get_it.dart';
import 'package:maya_assessment_exam/core/database/daos/users_dao.dart';
import 'package:maya_assessment_exam/data/repositories/user_repository_impl.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';

final getIt = GetIt.instance;

Future<void> diDomainSetup() async {
  getIt
    //Repository
    ..registerLazySingleton<UserRepository>(() => UserRepositoryImpl())
    //UseCase
    ..registerLazySingleton<LoginUsecase>(
      () => LoginUsecase(repository: getIt()),
    )
    ..registerLazySingleton<SaveUserUseCase>(
      () => SaveUserUseCase(repository: getIt()),
    )
    ..registerLazySingleton<GetUserUseCase>(
      () => GetUserUseCase(repository: getIt()),
    )
    //DAOs
    ..registerLazySingleton<UserDao>(() => UserDao(getIt()));
}
