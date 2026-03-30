import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:logger/web.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/core/network/api_client.dart';
import 'package:maya_assessment_exam/core/routes/app_router.dart';

final getIt = GetIt.instance;

Future<void> diCoreSetup() async {
  getIt
    ..registerSingleton<AppRouter>(AppRouter())
    ..registerSingleton<AppDatabase>(AppDatabase())
    ..registerSingleton<ApiClient>(ApiClient())
    ..registerSingleton<Logger>(Logger())
    ..registerSingleton<InternetConnection>(InternetConnection());
}
