import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:maya_assessment_exam/core/config/app_routes.dart';
import 'package:maya_assessment_exam/core/localizations/strings.dart';
import 'package:maya_assessment_exam/core/themes/app_colors.dart';
import 'package:maya_assessment_exam/core/themes/app_dimens.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_password_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_scaffold.dart';
import 'package:maya_assessment_exam/presentation/widgets/app_text_field.dart';
import 'package:maya_assessment_exam/presentation/widgets/primary_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameTextEditingController = TextEditingController(
    text: "davedecastro",
  );
  TextEditingController passwordTextEditingController = TextEditingController(
    text: "Password123",
  );

  String? _errorText;
  bool _isSuccessfulLogin = false;

  @override
  Widget build(BuildContext context) {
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
                  isEnabled: !_isSuccessfulLogin,
                ),

                Gap(dimension16),

                // Password
                AppPasswordTextField(
                  textEditingController: passwordTextEditingController,
                  label: Strings.password,
                  hint: Strings.enterYourPassword,
                  isEnabled: !_isSuccessfulLogin,
                ),

                Gap(dimension24),

                // Button
                SizedBox(
                  width: double.maxFinite,
                  child: PrimaryButton(
                    text: Strings.signIn,
                    isLoading: _isSuccessfulLogin,
                    onPressed: () {
                      // TODO: Implement connection to repository
                      String username = usernameTextEditingController.text;
                      String password = passwordTextEditingController.text;
                      setState(() {
                        if (username.isEmpty || password.isEmpty) {
                          _errorText = Strings.loginEmptyFields;
                        } else if (username != "davedecastro" ||
                            password != "Password123") {
                          _errorText = Strings.loginErrorFields;
                        } else {
                          _isSuccessfulLogin = true;
                          context.goNamed(ROUTES.dashboard.screenName);
                        }
                      });
                    },
                  ),
                ),

                if (_errorText?.isNotEmpty == true && !_isSuccessfulLogin) ...[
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
                        _errorText ?? Strings.loginEmptyFields,
                        style: TextStyle(color: error, fontSize: dimension16),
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
  }
}
