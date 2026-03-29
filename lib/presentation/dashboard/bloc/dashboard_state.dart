import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {}

final class GetDashboardDetailsSuccess extends DashboardState {
  final User user;
  final List<Transaction> transactions;

  GetDashboardDetailsSuccess({required this.user, required this.transactions});
}

final class GetUserFailure extends DashboardState {
  final String error;

  GetUserFailure(this.error);
}

final class DashboardDetailsLoading extends DashboardState {}

final class GetTransactionsFailure extends DashboardState {
  final String error;

  GetTransactionsFailure(this.error);
}
