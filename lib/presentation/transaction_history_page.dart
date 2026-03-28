import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/transaction_card.dart';

class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  // TODO: update when API is available
  final transactions = List.generate(
    10,
    (index) => Transaction(
      activity: "Money Sent",
      amount: index == 4 ? 300 : 1,
      date: "March ${index == 4 ? 27 : 28}, 2026",
      completed: index % 2 == 0,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          spacing: dimension24,
          children: [
            // App header
            AppHeader(
              navigationWidget: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(Icons.arrow_back, color: gray),
              ),
              titleWidget: Align(
                alignment: Alignment.center,
                child: Text(
                  Strings.transactionHistory,
                  style: TextStyle(
                    color: white,
                    fontSize: dimension20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // History List
            Expanded(
              child: ListView.separated(
                itemCount: transactions.length,
                padding: EdgeInsets.symmetric(horizontal: dimension16),
                itemBuilder: (BuildContext context, int index) {
                  var transaction = transactions[index];
                  return TransactionCard(transaction: transaction);
                },
                separatorBuilder: (context, index) {
                  return Gap(dimension12);
                },
              ),
            ),

            // Summary
            SizedBox(
              width: double.maxFinite,
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: dimension8,
                  children: [
                    Text(Strings.summary, style: TextStyle(color: gray)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Strings.totalTransactions,
                          style: TextStyle(color: white),
                        ),
                        Text(
                          "${transactions.length}",
                          style: TextStyle(color: white),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(Strings.totalSent, style: TextStyle(color: white)),
                        Text(
                          // TODO: integrate total sent here
                          "₱100",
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
    );
  }
}
