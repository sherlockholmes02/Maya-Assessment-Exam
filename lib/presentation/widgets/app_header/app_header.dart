import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/domain/use_cases/transaction_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/bloc/app_header_bloc.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_header/bloc/app_header_state.dart';

class AppHeader extends StatelessWidget {
  final Widget? navigationWidget, titleWidget;
  const AppHeader({super.key, this.navigationWidget, this.titleWidget});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppHeaderCubit(
        logoutUserUseCase: getIt<LogoutUserUseCase>(),
        deleteTransactionsUseCase: getIt<DeleteTransactionsUseCase>(),
      ),
      child: AppHeaderView(
        navigationWidget: navigationWidget,
        titleWidget: titleWidget,
      ),
    );
  }
}

class AppHeaderView extends StatefulWidget {
  final Widget? navigationWidget, titleWidget;
  const AppHeaderView({super.key, this.navigationWidget, this.titleWidget});

  @override
  State<AppHeaderView> createState() => _AppHeaderViewState();
}

class _AppHeaderViewState extends State<AppHeaderView> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppHeaderCubit, AppHeaderState>(
      listener: (context, state) {
        if (state is LogoutSuccess) {
          context.goNamed(ROUTES.login.screenName);
        }
      },
      builder: (context, state) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ?widget.navigationWidget,
            Gap(dimension12),
            Expanded(child: widget.titleWidget ?? SizedBox.shrink()),
            IconButton(
              onPressed: () {
                context.read<AppHeaderCubit>().logout();
                context.goNamed(ROUTES.login.screenName);
              },
              icon: Icon(Icons.logout, color: gray),
            ),
          ],
        );
      },
    );
  }
}
