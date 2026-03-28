import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';

@immutable
sealed class TransactionHistoryState {}

final class TransactionHistoryInitial extends TransactionHistoryState {}

final class GetTransactionHistorySucccess extends TransactionHistoryState {
  final List<Transaction> transactions;

  GetTransactionHistorySucccess({required this.transactions});
}

final class GetTransactionHistoryFailure extends TransactionHistoryState {
  final String error;

  GetTransactionHistoryFailure(this.error);
}

final class TransactionHistoryLoading extends TransactionHistoryState {}
