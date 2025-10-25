import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:myapp/old/main.dart';

class Loginpage extends StatefulWidget {
  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = "Please enter email and password";
        _isLoading = false;
      });
      return;
    }

    // if(!RegExp("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(email)){
    //   setState(() {
    //     _errorMessage = "Please enter a valid email";
    //     _isLoading = false;
    //   });
    //   return;
    // }
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Login Successful! Welcome back , $email',
            textDirection: TextDirection.ltr,
          ),
        ),
      );

      Navigator.push(context, MaterialPageRoute(builder: (context) => Demo()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Suggested code may be subject to a license. Learn more: ~LicenseLog:3869047607.
      appBar: AppBar(
        title: Text('Login Page', textDirection: TextDirection.ltr),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.8),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: _errorMessage,
                ),
              ),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: _errorMessage,
                ),
              ),

              SizedBox(height: 16),

              _isLoading ? CircularProgressIndicator() : ElevatedButton(
                onPressed: _login,
                child: Text('Login' , textDirection: TextDirection.ltr),
              )
            ],
          ),
        ),
      ),
    );
  }
}