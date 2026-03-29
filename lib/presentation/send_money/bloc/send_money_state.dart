import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

@immutable
sealed class SendMoneyState {}

final class SendMoneyInitial extends SendMoneyState {}

final class GetUserSuccess extends SendMoneyState {
  final User user;

  GetUserSuccess({required this.user});
}

final class GetUserFailure extends SendMoneyState {
  final String error;

  GetUserFailure(this.error);
}

final class SendMoneySuccess extends SendMoneyState {
  final User user;

  SendMoneySuccess({required this.user});
}

final class SendMoneyFailure extends SendMoneyState {
  final String error;

  SendMoneyFailure(this.error);
}

final class SendMoneyLoading extends SendMoneyState {}
