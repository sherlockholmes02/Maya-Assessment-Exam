import 'package:flutter/material.dart';

@immutable
sealed class AppHeaderState {}

final class AppHeaderInitial extends AppHeaderState {}

final class LogoutSuccess extends AppHeaderState {
  LogoutSuccess();
}

final class LogoutFailure extends AppHeaderState {
  final String error;

  LogoutFailure(this.error);
}
