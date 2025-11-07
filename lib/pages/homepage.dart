import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tecspine_1st_work/controller/auth_controller.dart';
import 'package:tecspine_1st_work/pages/Login.dart';
import 'package:tecspine_1st_work/pages/welcome.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome , ", style: TextStyle(fontSize: 30)),
            ElevatedButton(
              onPressed: () async {
                await ref.read(authStateProvider.notifier).userLogout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text("Log out"),
            ),
          ],
        ),
      ),
    );
  }
}
