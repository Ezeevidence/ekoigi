import 'package:eko_igi/shared/widgets/app_text.dart';
import 'package:eko_igi/view_model/auth_view_model/auth_view_model.dart';
import 'package:eko_igi/views/auth/signup.dart';
import 'package:eko_igi/views/bottom_nav/bottom_nav.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_validator/the_validator.dart';

import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';
import '../../shared/widgets/spacers.dart';
import '../../utils/route_manager.dart';

class SignIn extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SignInState();
  }
}

class _SignInState extends State<SignIn> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool rememberMe = false;


  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
      if (authProvider.isLoading) {
        return Center(child: CircularProgressIndicator());
      }
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeightSpacer(0.16),
                            AppText(
                              "Welcome back 👋",
                              size: 18,
                              weight: FontWeight.w500,

                            ),
                            HeightSpacer(0.02),
                            TextInputForm(
                                hint: "Email",
                                controller: _emailController,
                                validate: FieldValidator.required(),
                                focusNode: emailFocusNode),
                            HeightSpacer(0.016),
                            TextInputForm(
                                hint: "Password",
                                isPassword: true,
                                controller: _passwordController,
                                validate: FieldValidator.required(),
                                focusNode: passwordFocusNode),
                            HeightSpacer(0.03),
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            Container()
                                            // ForgotPassword(
                                            //     showBackButton: true)
                                    ),
                                  );
                                },
                                child: AppText(
                                 "Forgot Password?",
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                            HeightSpacer(0.05),
                            AppButton("Login",
                                enabled: _emailController.text.isNotEmpty &&
                                    _passwordController.text.isNotEmpty,
                                onTap: () async {
                              login(context);
                              if (formKey.currentState?.validate() ?? false) {
                                bool success = await authProvider.signIn(
                                  _emailController.text,
                                  _passwordController.text,
                                );
                                if (success) {
                                  changeRouteRemove(context, const BottomNav());
                                }
                              }
                                })
                          ],
                        ),
                      ),
                    )),
                Align(
                  alignment: Alignment.center,
                  child: Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't have an account yet? ",
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                             fontSize: 14, fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: "Sign up",
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          SignUp()
                                          // CreateAccount()
                                  ),
                                      (route) => false);
                            },
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),
                HeightSpacer(0.06),
              ],
            ),

          ),
        );}
      ),
    );
  }

  void login(BuildContext context,) async {
    if (formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();

      Navigator.push(context, MaterialPageRoute(builder: (context)=> BottomNav()));
      // var login = await viewModel.signIn(
      //     SignInModel(
      //         email: _emailController.text, password: _passwordController.text),
      //     context);
      // if (login) {
      //
      //
      //     Navigator.pushAndRemoveUntil(
      //         context,
      //         MaterialPageRoute(builder: (context) => const BottomNav()),
      //             (route) => false);
      }

    }
  }


