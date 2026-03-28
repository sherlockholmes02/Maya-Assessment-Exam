import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';

class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  TextEditingController amountTextEditingController = TextEditingController();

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
                navigationWidget: IconButton(
                  onPressed: () {
                    // TODO: Implement back button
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
                        // TODO: integrate API here
                        "₱200.00",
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
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                      ],
                      fontSize: dimension28,
                      prefixIcon: Text(
                        Strings.pesoSign,
                        style: TextStyle(color: gray, fontSize: dimension28),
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
                        String amount = amountTextEditingController.text;
                        // TODO: Implement this when API is available
                        _showResultBottomSheet.call(
                          context: context,
                          isSuccess: amount.isNotEmpty,
                          amount: amount,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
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
              Container(
                width: dimension80,
                height: dimension80,
                decoration: BoxDecoration(
                  color: isSuccess ? success : errorAccent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSuccess ? Icons.check : Icons.cancel_outlined,
                  color: isSuccess ? successAccent : errorIconColor,
                  size: dimension40,
                ),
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
                    // TODO: Implement button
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
