import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_card.dart';

class TransactionCard extends StatelessWidget {
  final Transaction transaction;
  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: dimension40,
            height: dimension40,
            decoration: BoxDecoration(
              color: successAccent,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_outward, color: success),
          ),
          Gap(dimension12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.activity,
                  style: TextStyle(color: white, fontWeight: FontWeight.bold),
                ),
                Gap(dimension4),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: dimension14, color: gray),
                    Gap(dimension4),
                    Text(
                      transaction.date,
                      style: TextStyle(color: gray, fontSize: dimension12),
                    ),
                  ],
                ),
                Gap(dimension8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: dimension10,
                    vertical: dimension4,
                  ),
                  decoration: BoxDecoration(
                    color: transaction.completed ? success : errorIconColor,
                    borderRadius: BorderRadius.circular(dimension12),
                  ),
                  child: Text(
                    transaction.completed ? Strings.completed : Strings.failed,
                    style: TextStyle(
                      color: transaction.completed
                          ? successAccent
                          : errorAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: dimension10,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Amount
          Text(
            "-₱${transaction.amount.toStringAsFixed(2)}",
            style: TextStyle(
              color: transaction.completed ? primaryColorAccent : error,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
