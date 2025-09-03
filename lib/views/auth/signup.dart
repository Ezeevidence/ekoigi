import 'package:eko_igi/shared/widgets/app_text.dart';
import 'package:eko_igi/utils/route_manager.dart';
import 'package:eko_igi/view_model/auth_view_model/auth_view_model.dart';
import 'package:eko_igi/views/auth/login.dart';
import 'package:eko_igi/views/bottom_nav/bottom_nav.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_validator/the_validator.dart';

import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';
import '../../shared/widgets/spacers.dart';

class SignUp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SignUpState();
  }
}

class _SignUpState extends State<SignUp> {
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
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    // TODO: implement dispose
    super.dispose();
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
                              "Create an account",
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
                            HeightSpacer(0.05),
                            AppButton("Sign Up",
                                enabled: _emailController.text.isNotEmpty &&
                                    _passwordController.text.isNotEmpty,
                                onTap: () async{
                                  if (formKey.currentState?.validate() ?? false) {
                                    bool success = await authProvider.signUp(
                                      _emailController.text,
                                      _passwordController.text,
                                    );
                                    if (success) {
changeRouteRemove(context, const BottomNav());
                                    }
                                  }

                                  // login(context, userViewModel,
                                  //     materialViewModel);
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
                          text: "Already have an account? ",
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontSize: 14, fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: "Login",
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          SignIn()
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

          )
      );
    },
      ),
    );
  }

  void signUp(BuildContext context,) async {
    if (formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
    }

  }
}


