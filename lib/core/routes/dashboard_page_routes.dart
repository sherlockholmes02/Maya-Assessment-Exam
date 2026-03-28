import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/presentation/dashboard_page.dart';

class DashboardRoutes {
  static final GoRoute entryRoute = GoRoute(
    path: ROUTES.dashboard.screenPath,
    name: ROUTES.dashboard.screenName,
    builder: (context, state) => const DashboardPage(),
  );
}
