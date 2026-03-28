import 'package:flutter/material.dart';
import 'package:maya_assessment_exam/data/models/login_param/login_param.dart';

@immutable
sealed class LoginEvent {}

final class LoginRequested extends LoginEvent {
  final LoginParam loginParam;

  LoginRequested({required this.loginParam});
}

final class GetUserRequested extends LoginEvent {
  GetUserRequested();
}
