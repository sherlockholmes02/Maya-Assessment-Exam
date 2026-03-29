import 'package:flutter/material.dart';

@immutable
sealed class DashboardEvent {}

final class DashboardDetailsRequested extends DashboardEvent {
  DashboardDetailsRequested();
}
