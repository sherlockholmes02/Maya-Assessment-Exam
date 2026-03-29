import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/presentation/dashboard/dashboard_page.dart';

class DashboardRoutes {
  static final GoRoute entryRoute = GoRoute(
    path: ROUTES.dashboard.screenPath,
    name: ROUTES.dashboard.screenName,
    builder: (context, state) {
      final user = state.extra as User;
      return DashboardPage(user: user);
    },
  );
}
