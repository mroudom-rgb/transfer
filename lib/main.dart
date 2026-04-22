import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/login_screen.dart';

void main() {
  runApp(const ABABankClone());
}

class ABABankClone extends StatelessWidget {
  const ABABankClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ABA Bank Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF013F7C), // Removed 'const' here
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const LoginScreen(),
    );
  }
}
