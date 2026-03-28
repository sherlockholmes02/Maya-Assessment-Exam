enum ROUTES { login, dashboard, sendMoney, transactionHistory }

extension AppPageExtension on ROUTES {
  String get screenPath {
    switch (this) {
      case ROUTES.login:
        return "/login";
      case ROUTES.dashboard:
        return "/dashboard";
      case ROUTES.sendMoney:
        return "/sendMoney";
      case ROUTES.transactionHistory:
        return "/transactionHistory";
    }
  }

  String get screenName {
    switch (this) {
      case ROUTES.login:
        return "LOGIN";
      case ROUTES.dashboard:
        return "DASHBOARD";
      case ROUTES.sendMoney:
        return "SENDMONEY";
      case ROUTES.transactionHistory:
        return "TRANSACTIONHISTORY";
    }
  }

  String get screenTitle {
    switch (this) {
      case ROUTES.login:
        return "Login";
      case ROUTES.dashboard:
        return "Dashboard";
      case ROUTES.sendMoney:
        return "Send Money";
      case ROUTES.transactionHistory:
        return "Transaction History";
    }
  }
}
