import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/presentation/send_money/send_money_page.dart';

class SendMoneyPageRoutes {
  static final GoRoute entryRoute = GoRoute(
    path: ROUTES.sendMoney.screenPath,
    name: ROUTES.sendMoney.screenName,
    builder: (context, state) => const SendMoneyPage(),
  );
}
