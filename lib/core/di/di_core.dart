import 'package:get_it/get_it.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/core/routes/app_router.dart';

final getIt = GetIt.instance;

Future<void> diCoreSetup() async {
  final nzaaDatabase = AppDatabase();

  getIt
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<AppDatabase>(nzaaDatabase);
}
