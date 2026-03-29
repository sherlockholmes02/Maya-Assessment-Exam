import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:maya_assessment_exam/presentation/dashboard/bloc/dashboard_state.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/encircled_icon.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:maya_assessment_exam/presentation/widgets/secondary_button.dart';

class DashboardPage extends StatelessWidget {
  final User user;
  const DashboardPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc(
        getUserUseCase: getIt<GetUserUseCase>(),
        getLocalTransactionsUseCase: getIt<GetLocalTransactionsUseCase>(),
        getTransactionsUseCase: getIt<GetTransactionsUseCase>(),
      ),
      child: DashboardView(user: user),
    );
  }
}

class DashboardView extends StatefulWidget {
  final User user;
  const DashboardView({super.key, required this.user});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  bool _hideBalance = false;
  late User user;

  @override
  void initState() {
    super.initState();
    user = widget.user;
    context.read<DashboardBloc>().add(DashboardDetailsRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return AppScaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.all(dimension16),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  // App header
                  AppHeader(
                    navigationWidget: Container(
                      width: dimension48,
                      height: dimension48,
                      decoration: BoxDecoration(
                        color: primaryColorAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.wallet_rounded, color: black),
                    ),
                    titleWidget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Strings.welcomeBack,
                          style: TextStyle(color: gray),
                        ),
                        Gap(dimension2),
                        Text(
                          widget.user.name,
                          style: TextStyle(
                            color: white,
                            fontWeight: FontWeight.bold,
                            fontSize: dimension16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Gap(dimension24),

                  // Wallet Card
                  if (state is GetUserFailure)
                    SizedBox(
                      width: double.maxFinite,
                      child: AppCard(
                        child: Column(
                          children: [
                            EncircledIcon(
                              backgroundColor: errorAccent,
                              icon: Icons.cancel_outlined,
                              iconColor: errorIconColor,
                            ),
                            Gap(dimension24),
                            Text(
                              Strings.tryAgain,
                              style: TextStyle(
                                fontSize: dimension32,
                                color: white,
                              ),
                            ),
                            Gap(dimension4),
                            Text(
                              Strings.unknownError,
                              style: TextStyle(
                                fontSize: dimension16,
                                color: gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    AppCard(
                      child: (state is DashboardDetailsLoading)
                          ? Center(
                              child: CircularProgressIndicator(
                                color: primaryColorAccent,
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      Strings.walletBalance,
                                      style: TextStyle(color: gray),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        _hideBalance
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: gray,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _hideBalance = !_hideBalance;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                                Gap(dimension8),
                                Text(
                                  _hideBalance
                                      ? "₱*****"
                                      : (state is GetDashboardDetailsSuccess)
                                      ? "₱${state.user.balance.toStringAsFixed(2)}"
                                      : "₱${widget.user.balance.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: dimension32,
                                    fontWeight: FontWeight.bold,
                                    color: white,
                                  ),
                                ),
                                Gap(dimension4),
                                Text(
                                  Strings.philippinePeso,
                                  style: TextStyle(color: gray),
                                ),
                              ],
                            ),
                    ),

                  Gap(dimension24),

                  // Send Money Button
                  PrimaryButton(
                    text: Strings.sendMoney,
                    leadingIcon: Icons.send_rounded,
                    onPressed: () async {
                      final result = await context.pushNamed(
                        ROUTES.sendMoney.screenName,
                      );
                      if (result == true) {
                        // ignore: use_build_context_synchronously
                        context.read<DashboardBloc>().add(
                          DashboardDetailsRequested(),
                        );
                      }
                    },
                  ),
                  Gap(dimension8),
                  // Send Money Button
                  SecondaryButton(
                    leadingIcon: Icons.history,
                    text: Strings.viewTransactions,
                    onPressed: () {
                      context.pushNamed(ROUTES.transactionHistory.screenName);
                    },
                  ),

                  Gap(dimension24),

                  // Recent Activity
                  if (state is GetTransactionsFailure ||
                      state is DashboardDetailsLoading)
                    SizedBox(
                      width: double.maxFinite,
                      child: AppCard(
                        child: Column(
                          children: [
                            if (state is GetTransactionsFailure) ...[
                              EncircledIcon(
                                backgroundColor: errorAccent,
                                icon: Icons.cancel_outlined,
                                iconColor: errorIconColor,
                              ),
                              Gap(dimension24),
                              Text(
                                Strings.tryAgain,
                                style: TextStyle(
                                  fontSize: dimension32,
                                  color: white,
                                ),
                              ),
                              Gap(dimension4),
                              Text(
                                Strings.unknownError,
                                style: TextStyle(
                                  fontSize: dimension16,
                                  color: gray,
                                ),
                              ),
                            ] else
                              Center(
                                child: CircularProgressIndicator(
                                  color: primaryColorAccent,
                                ),
                              ),
                          ],
                        ),
                      ),
                    )
                  else if (state is GetDashboardDetailsSuccess)
                    SizedBox(
                      width: double.maxFinite,
                      child: AppCard(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Strings.recentActivity,
                              style: TextStyle(color: gray),
                            ),
                            Gap(dimension8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.transactions[0].activity,
                                      style: TextStyle(
                                        color: white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Gap(dimension4),
                                    Text(
                                      state.transactions[0].date,
                                      style: TextStyle(color: gray),
                                    ),
                                  ],
                                ),
                                Text(
                                  '₱${state.transactions[0].amount.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    color: primaryColorAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
