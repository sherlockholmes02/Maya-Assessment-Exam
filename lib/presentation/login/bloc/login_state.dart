import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginSuccess extends LoginState {
  final User user;

  LoginSuccess({required this.user});
}

final class LoginFailure extends LoginState {
  final String error;

  LoginFailure(this.error);
}

final class LoginLoading extends LoginState {}
