import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/di/di_core.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/data/models/login_param/login_param.dart';
import 'package:maya_assessment_exam/domain/use_cases/login_usecases.dart';
import 'package:maya_assessment_exam/domain/use_cases/users_usecases.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_bloc.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_event.dart';
import 'package:maya_assessment_exam/presentation/login/bloc/login_state.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_password_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(
        loginUsecase: getIt<LoginUsecase>(),
        saveUserUseCase: getIt<SaveUserUseCase>(),
        getUserUseCase: getIt<GetUserUseCase>(),
      ),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController usernameTextEditingController = TextEditingController(
    text: "davedecastro",
  );
  TextEditingController passwordTextEditingController = TextEditingController(
    text: "Password123",
  );

  String? _errorText;

  @override
  void initState() {
    super.initState();
    context.read<LoginBloc>().add(GetUserRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.goNamed(ROUTES.dashboard.screenName, extra: state.user);
        }

        if (state is LoginLoading) {
          _errorText = null;
        }
      },
      builder: (context, state) {
        return AppScaffold(
          body: Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: dimension24),
                padding: const EdgeInsets.all(dimension24),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(dimension24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Wallet Icon
                    Container(
                      width: dimension70,
                      height: dimension70,
                      decoration: BoxDecoration(
                        color: primaryColorAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.wallet_rounded,
                        color: black,
                        size: dimension32,
                      ),
                    ),

                    Gap(dimension20),

                    // Title
                    Text(
                      Strings.appName,
                      style: TextStyle(
                        fontSize: dimension28,
                        fontWeight: FontWeight.bold,
                        color: white,
                      ),
                    ),

                    Gap(dimension8),

                    // Subtitle
                    Text(
                      Strings.signInToYourAccount,
                      style: TextStyle(fontSize: dimension14, color: gray),
                    ),

                    Gap(dimension24),

                    // Username
                    AppTextField(
                      textEditingController: usernameTextEditingController,
                      label: Strings.username,
                      hint: Strings.enterYourUsername,
                      isEnabled: state is! LoginLoading,
                    ),

                    Gap(dimension16),

                    // Password
                    AppPasswordTextField(
                      textEditingController: passwordTextEditingController,
                      label: Strings.password,
                      hint: Strings.enterYourPassword,
                      isEnabled: state is! LoginLoading,
                    ),

                    Gap(dimension24),

                    // Button
                    SizedBox(
                      width: double.maxFinite,
                      child: PrimaryButton(
                        text: Strings.signIn,
                        isLoading: (state is LoginLoading),
                        onPressed: () {
                          String username = usernameTextEditingController.text;
                          String password = passwordTextEditingController.text;
                          if (username.isEmpty || password.isEmpty) {
                            setState(() {
                              _errorText = Strings.loginEmptyFields;
                            });
                          } else {
                            context.read<LoginBloc>().add(
                              LoginRequested(
                                loginParam: LoginParam(
                                  username: username,
                                  password: password,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),

                    if (_errorText != null || state is LoginFailure) ...[
                      Gap(dimension16),
                      SizedBox(
                        width: double.maxFinite,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: dimension8,
                            horizontal: dimension16,
                          ),
                          decoration: BoxDecoration(
                            color: errorBackground,
                            borderRadius: BorderRadius.circular(dimension8),
                            border: BoxBorder.all(color: errorBorder),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            (state is LoginFailure)
                                ? state.error
                                : _errorText ?? '',
                            style: TextStyle(
                              color: error,
                              fontSize: dimension16,
                            ),
                          ),
                        ),
                      ),
                    ],

                    Gap(dimension16),

                    // Footer
                    Text(
                      Strings.loginDisclaimer,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: dimension12, color: gray),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
