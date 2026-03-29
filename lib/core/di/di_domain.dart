import 'package:get_it/get_it.dart';
import 'package:maya_assessment_exam/core/database/daos/transaction/transaction_dao.dart';
import 'package:maya_assessment_exam/core/database/daos/user/users_dao.dart';
import 'package:maya_assessment_exam/data/repositories/transaction_repository_impl.dart';
import 'package:maya_assessment_exam/data/repositories/user_repository_impl.dart';
import 'package:maya_assessment_exam/domain/repositories/transaction_repository.dart';
import 'package:maya_assessment_exam/domain/repositories/user_repository.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';

final getIt = GetIt.instance;

Future<void> diDomainSetup() async {
  getIt
    //Repository
    ..registerLazySingleton<UserRepository>(() => UserRepositoryImpl())
    ..registerLazySingleton<TransactionRepository>(
      () => TransactionRepositoryImpl(),
    )
    //UseCase
    ..registerLazySingleton<LoginUsecase>(
      () => LoginUsecase(repository: getIt()),
    )
    ..registerLazySingleton<SaveUserUseCase>(
      () => SaveUserUseCase(repository: getIt()),
    )
    ..registerLazySingleton<UpdateUserUseCase>(
      () => UpdateUserUseCase(repository: getIt()),
    )
    ..registerLazySingleton<GetUserUseCase>(
      () => GetUserUseCase(repository: getIt()),
    )
    ..registerLazySingleton<GetTransactionsUseCase>(
      () => GetTransactionsUseCase(repository: getIt()),
    )
    ..registerLazySingleton<SaveTransactionsUseCase>(
      () => SaveTransactionsUseCase(repository: getIt()),
    )
    ..registerLazySingleton<GetLocalTransactionsUseCase>(
      () => GetLocalTransactionsUseCase(repository: getIt()),
    )
    ..registerLazySingleton<AddTransactionUseCase>(
      () => AddTransactionUseCase(repository: getIt()),
    )
    ..registerLazySingleton<LogoutUserUseCase>(
      () => LogoutUserUseCase(repository: getIt()),
    )
    ..registerLazySingleton<DeleteTransactionsUseCase>(
      () => DeleteTransactionsUseCase(repository: getIt()),
    )
    //DAOs
    ..registerLazySingleton<TransactionDao>(() => TransactionDao(getIt()))
    ..registerLazySingleton<UserDao>(() => UserDao(getIt()));
}
