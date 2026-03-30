import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_bloc.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_event.dart';
import 'package:maya_assessment_exam/presentation/transaction_history/bloc/transaction_history_state.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/encircled_icon.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import 'package:maya_assessment_exam/presentation/widgets/transaction_card.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TransactionHistoryBloc(
        getTransactionsUseCase: getIt<GetTransactionsUseCase>(),
        saveTransactionsUseCase: getIt<SaveTransactionsUseCase>(),
        getLocalTransactionsUseCase: getIt<GetLocalTransactionsUseCase>(),
        internetConnection: getIt<InternetConnection>(),
      ),
      child: TransactionHistoryView(),
    );
  }
}

class TransactionHistoryView extends StatefulWidget {
  const TransactionHistoryView({super.key});

  @override
  State<TransactionHistoryView> createState() => _TransactionHistoryViewState();
}

class _TransactionHistoryViewState extends State<TransactionHistoryView> {
  List<Transaction> transactions = [];
  double total = 0;

  @override
  void initState() {
    super.initState();
    context.read<TransactionHistoryBloc>().add(
      GetTransactionHistoryRequested(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionHistoryBloc, TransactionHistoryState>(
      listener: (context, state) {
        if (state is GetTransactionHistorySucccess) {
          transactions = state.transactions;
          for (var t in state.transactions) {
            if (t.completed) {
              total += t.amount;
            }
          }
        }
      },
      builder: (context, state) {
        return AppScaffold(
          body: SafeArea(
            child: Column(
              spacing: dimension24,
              children: [
                // App header
                AppHeader(
                  navigationWidget: IconButton(
                    onPressed: () {
                      context.pop(true);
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
                if (state is TransactionHistoryLoading)
                  Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: primaryColorAccent,
                      ),
                    ),
                  )
                else if (state is GetTransactionHistoryFailure)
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
                            state.error,
                            style: TextStyle(
                              fontSize: dimension16,
                              color: gray,
                            ),
                          ),
                          Gap(dimension24),
                          PrimaryButton(
                            text: Strings.sendMoneyNow,
                            onPressed: () {
                              context.pop();
                              context.pushNamed(ROUTES.sendMoney.screenName);
                            },
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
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
                              Text(
                                Strings.totalSent,
                                style: TextStyle(color: white),
                              ),
                              Text(
                                "-₱${total.toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: error,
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
              ],
            ),
          ),
        );
      },
    );
  }
}
