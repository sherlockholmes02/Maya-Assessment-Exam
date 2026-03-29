import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

@immutable
sealed class SendMoneyEvent {}

final class GetUserRequested extends SendMoneyEvent {
  GetUserRequested();
}

final class SendMoneyRequested extends SendMoneyEvent {
  final double balance;
  final User user;
  SendMoneyRequested({required this.user, required this.balance});
}
