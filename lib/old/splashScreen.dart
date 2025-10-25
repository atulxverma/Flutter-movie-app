// import 'main.dart';
import 'package:flutter/material.dart';
import 'package:myapp/models/old/loginPage.dart';
//import 'package:myapp/main.dart';


class SplashScreeen extends StatefulWidget {
  const SplashScreeen({super.key});

  @override
  State<SplashScreeen> createState() => _SplashScreenState();
}

// Suggested code may be subject to a license. Learn more: ~LicenseLog:2319077137.
class _SplashScreenState extends State<SplashScreeen> {
  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  // Suggested code may be subject to a license. Learn more: ~LicenseLog:590868729.
  // Suggested code may be subject to a license. Learn more: ~LicenseLog:2549224573.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.network(
          "https://tse4.mm.bing.net/th?id=OIP.WL21IY1Cw_39Gocs-LGnWQHaEo&pid=Api&P=0&h=180",
        ),
      ),
    );
  }

  void _checkOnboardingStatus() async {
    // final prefs = await SharedPreferences.getInstance();
    // final isOnboardingCompleted = prefs.getBool('onboardingCompleted') ?? false;
    await Future.delayed(Duration(seconds: 10), () {});

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Loginpage()),
    );
  }
}