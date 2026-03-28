import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/transaction_history_page.dart';

class TransactionHistoryPageRoutes {
  static final GoRoute entryRoute = GoRoute(
    path: ROUTES.transactionHistory.screenPath,
    name: ROUTES.transactionHistory.screenName,
    builder: (context, state) => const TransactionHistoryPage(),
  );
}
