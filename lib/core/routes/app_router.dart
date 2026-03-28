import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/routes/dashboard_page_routes.dart';
import 'package:maya_assessment_exam/core/routes/login_page_routes.dart';
import 'package:maya_assessment_exam/core/routes/send_money_page_routes.dart';
import 'package:maya_assessment_exam/core/routes/transaction_history_page_routes.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      debugLogDiagnostics: true,
      initialLocation: ROUTES.login.screenPath,
      routes: [
        LoginRoutes.entryRoute,
        DashboardRoutes.entryRoute,
        SendMoneyPageRoutes.entryRoute,
        TransactionHistoryPageRoutes.entryRoute,
      ],
    );
  }
}
