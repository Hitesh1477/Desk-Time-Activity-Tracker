import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'dashboard_screen.dart'; // The next screen after login

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: passwordController,
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                ),
                SizedBox(height: 20),

                if (authProvider.error != null)
                  Text(authProvider.error!,
                      style: TextStyle(color: Colors.red, fontSize: 14)),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: authProvider.isLoading
                      ? null
                      : () async {
                          bool success = await authProvider.login(
                            emailController.text,
                            passwordController.text,
                          );

                          if (success) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => DashboardScreen()),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(authProvider.error ?? "Login failed")),
                            );
                          }
                        },
                  child: authProvider.isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text('Sign In'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
