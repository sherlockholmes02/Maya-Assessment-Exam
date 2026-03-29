import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_bloc.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_event.dart';
import 'package:maya_assessment_exam/presentation/send_money/bloc/send_money_state.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/encircled_icon.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';
import '../../core/di/di_core.dart';

class SendMoneyPage extends StatelessWidget {
  const SendMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SendMoneyBloc(
        getUserUseCase: getIt<GetUserUseCase>(),
        updateUserUseCase: getIt<UpdateUserUseCase>(),
        addTransactionUseCase: getIt<AddTransactionUseCase>(),
        getLocalTransactionsUseCase: getIt<GetLocalTransactionsUseCase>(),
      ),
      child: const SendMoneyView(),
    );
  }
}

class SendMoneyView extends StatefulWidget {
  const SendMoneyView({super.key});

  @override
  State<SendMoneyView> createState() => _SendMoneyViewState();
}

class _SendMoneyViewState extends State<SendMoneyView> {
  TextEditingController amountTextEditingController = TextEditingController();

  User? user;
  String? amount;
  @override
  void initState() {
    super.initState();
    context.read<SendMoneyBloc>().add(GetUserRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SendMoneyBloc, SendMoneyState>(
      listener: (context, state) {
        if (state is GetUserSuccess) {
          user = state.user;
        }

        if (state is SendMoneySuccess) {
          user = state.user;
          _showResultBottomSheet.call(
            context: context,
            isSuccess: true,
            amount: amount,
          );
        }

        if (state is SendMoneyFailure) {
          _showResultBottomSheet.call(
            context: context,
            isSuccess: false,
            amount: amount,
          );
        }
      },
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
                    navigationWidget: IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: Icon(Icons.arrow_back, color: gray),
                    ),
                    titleWidget: Align(
                      alignment: Alignment.center,
                      child: Text(
                        Strings.sendMoney,
                        style: TextStyle(
                          color: white,
                          fontSize: dimension20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Gap(dimension24),
                  if (state is SendMoneyLoading)
                    Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: primaryColorAccent,
                        ),
                      ),
                    )
                  else if (state is GetUserFailure)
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
                              Strings.oops,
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
                              text: Strings.backToDashboard,
                              onPressed: () {
                                context.pop();
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    SizedBox(
                      width: double.maxFinite,
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Strings.availableBalance,
                              style: TextStyle(color: gray),
                            ),
                            Gap(dimension8),
                            Text(
                              '₱${user?.balance.toStringAsFixed(2) ?? '0'}',
                              style: TextStyle(
                                fontSize: dimension28,
                                fontWeight: FontWeight.bold,
                                color: white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(dimension24),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            textEditingController: amountTextEditingController,
                            label: Strings.amountToSend,
                            hint: Strings.hintAmount,
                            textInputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}$'),
                              ),
                            ],
                            fontSize: dimension28,
                            prefixIcon: Text(
                              Strings.pesoSign,
                              style: TextStyle(
                                color: gray,
                                fontSize: dimension28,
                              ),
                            ),
                          ),
                          Gap(dimension8),
                          Text(
                            Strings.enterTheAmountInPHP,
                            style: TextStyle(color: gray),
                          ),
                          Gap(dimension24),
                          PrimaryButton(
                            text: Strings.submit,
                            onPressed: () {
                              amount = amountTextEditingController.text;

                              if (amount?.isEmpty == true) {
                                _showResultBottomSheet.call(
                                  context: context,
                                  isSuccess: false,
                                );
                                return;
                              }

                              if (user != null) {
                                double amountCount = double.parse(
                                  amount ?? '0.0',
                                );
                                if (amountCount == 0 ||
                                    amountCount > user!.balance) {
                                  _showResultBottomSheet.call(
                                    context: context,
                                    isSuccess: false,
                                  );
                                  return;
                                }
                                context.read<SendMoneyBloc>().add(
                                  SendMoneyRequested(
                                    user: user!,
                                    balance:
                                        double.tryParse(amount ?? "0") ?? 0.0,
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showResultBottomSheet({
    required BuildContext context,
    required bool isSuccess,
    String? amount,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: primaryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(dimension20)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: dimension20,
            vertical: dimension24,
          ),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(dimension24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: dimension40,
                height: dimension4,
                decoration: BoxDecoration(
                  color: gray,
                  borderRadius: BorderRadius.circular(dimension10),
                ),
              ),

              Gap(dimension24),

              // Icon circle
              EncircledIcon(
                backgroundColor: isSuccess ? success : errorAccent,
                icon: isSuccess ? Icons.check : Icons.cancel_outlined,
                iconColor: isSuccess ? successAccent : errorIconColor,
              ),

              Gap(dimension20),

              // Title
              Text(
                isSuccess
                    ? Strings.transactionSuccessful
                    : Strings.transactionFailed,
                style: TextStyle(
                  color: white,
                  fontSize: dimension20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Gap(dimension8),

              // Subtitle
              Text(
                isSuccess
                    ? "${Strings.youSuccessfullySent}$amount"
                    : Strings.pleaseEnterAValidAmount,
                textAlign: TextAlign.center,
                style: TextStyle(color: gray, fontSize: dimension14),
              ),

              Gap(dimension24),

              // Button
              SizedBox(
                width: double.maxFinite,
                child: PrimaryButton(
                  text: isSuccess ? Strings.backToDashboard : Strings.tryAgain,
                  onPressed: () {
                    if (isSuccess) {
                      context.pop();
                      context.pop(true);
                    } else {
                      context.pop();
                    }
                  },
                ),
              ),
              Gap(dimension12),
            ],
          ),
        );
      },
    );
  }
}
