import 'package:get_it/get_it.dart';
import 'package:maya_assessment_exam/data/repositories/user_repository_impl.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';

final getIt = GetIt.instance;

//TODO: Register domain dependencies here
Future<void> diDomainSetup() async {
  getIt
    //Repository Registration
    ..registerLazySingleton<UserRepository>(() => UserRepositoryImpl())
    //UseCase Registration
    ..registerLazySingleton<LoginUsecase>(
      () => LoginUsecase(repository: getIt()),
    );
}
