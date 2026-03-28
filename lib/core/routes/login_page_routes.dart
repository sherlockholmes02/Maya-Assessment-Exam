import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/presentation/login/login_page.dart';

class LoginRoutes {
  static final GoRoute entryRoute = GoRoute(
    path: ROUTES.login.screenPath,
    name: ROUTES.login.screenName,
    builder: (context, state) => const LoginPage(),
  );
}
