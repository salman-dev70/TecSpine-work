import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tecspine_1st_work/common%20widgets/textfields.dart';
import 'package:tecspine_1st_work/controller/auth_controller.dart';
import 'package:tecspine_1st_work/pages/homepage.dart';

class SignUp extends ConsumerStatefulWidget {
  const SignUp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignUpState();
}

class _SignUpState extends ConsumerState<SignUp> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController password = TextEditingController();
  final FocusNode nameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Center(
        child: Form(
          key: _formKey,
          child: SizedBox(
            width: 300,
            child: Column(
              spacing: 15,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonTextField(
                  label: "Name",
                  hint: "Enter your name",
                  prefixIcon: Icons.person,
                  controller: userNameController,
                  node: nameFocus,
                ),
                CommonTextField(
                  label: "Email",
                  hint: "Enter your email",
                  prefixIcon: Icons.email,
                  controller: emailController,
                  node: emailFocus,
                ),
                CommonTextField(
                  label: "Password",
                  hint: "Enter Your password",
                  prefixIcon: Icons.lock,
                  controller: password,
                  node: passwordFocus,
                ),
                ElevatedButton(
                  onPressed: () async {
                    ref
                        .read(authStateProvider.notifier)
                        .signUpUser(
                          username: userNameController.text.trim(),
                          email: emailController.text.trim(),
                          password: password.text.trim(),
                        );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                  child: Text("Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
