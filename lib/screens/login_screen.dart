import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_person, size: 80, color: Colors.white),
            const SizedBox(height: 20),
            const Text(
              "Enter PIN",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            // Add a simple button to bypass login for now
            ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              ),
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
