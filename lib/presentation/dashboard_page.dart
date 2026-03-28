import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:maya_assessment_exam/presentation/widgets/secondary_button.dart';

class DashboardPage extends StatefulWidget {
  final User user;
  const DashboardPage({super.key, required this.user});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _hideBalance = false;

  @override
  Widget build(BuildContext context) {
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
                    Text(Strings.welcomeBack, style: TextStyle(color: gray)),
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
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      // TODO: update with api data
                      _hideBalance
                          ? "₱*****"
                          : "₱${widget.user.balance.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: dimension32,
                        fontWeight: FontWeight.bold,
                        color: white,
                      ),
                    ),
                    Gap(dimension4),
                    Text(Strings.philippinePeso, style: TextStyle(color: gray)),
                  ],
                ),
              ),

              Gap(dimension24),

              // Send Money Button
              PrimaryButton(
                text: Strings.sendMoney,
                leadingIcon: Icons.send_rounded,
                onPressed: () {
                  context.pushNamed(ROUTES.sendMoney.screenName);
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
                                Strings.lastTransaction,
                                style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Gap(dimension4),
                              // TODO: update with api data
                              Text("3/27/2026", style: TextStyle(color: gray)),
                            ],
                          ),
                          Text(
                            widget.user.balance.toStringAsFixed(2),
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
  }
}
