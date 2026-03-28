import 'package:flutter/material.dart';

@immutable
sealed class TransactionHistoryEvent {}

final class GetTransactionHistoryRequested extends TransactionHistoryEvent {
  GetTransactionHistoryRequested();
}
