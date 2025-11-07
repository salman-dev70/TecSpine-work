import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tecspine_1st_work/common%20widgets/textfields.dart';
import 'package:tecspine_1st_work/controller/auth_controller.dart';
import 'package:tecspine_1st_work/pages/homepage.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController password = TextEditingController();

  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    ref.listen<AuthState>(authStateProvider, (previous, next) {
      if (next is LoadingSuccessfulState) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );
      }
    });

    return Scaffold(
      backgroundColor: Colors.amber,
      body: Center(
        child: SizedBox(
          width: 300,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16,
              children: [
                CommonTextField(
                  label: "Email",
                  hint: "Enter your email",
                  prefixIcon: Icons.email,
                  controller: emailController,
                  node: emailFocus,
                ),
                CommonTextField(
                  label: "password",
                  hint: "Enter your password",
                  prefixIcon: Icons.lock,
                  controller: password,
                  node: passwordFocus,
                ),
                switch (authState) {
                  InitialState() => ElevatedButton(
                    onPressed: () async {
                      ref.read(authStateProvider.notifier).loginUser();
                    },
                    child: Text("Login"),
                  ),
                  LoadingState() => CircularProgressIndicator(),
                  ErrorState(:final message) => Text(
                    " $message",
                    style: const TextStyle(color: Colors.red),
                  ),
                  LoadingSuccessfulState() => const SizedBox(),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}
