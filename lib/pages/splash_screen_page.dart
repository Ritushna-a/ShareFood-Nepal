import 'package:foodshare_nepal/pages/onboarding_page.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],
      body: Center(
        child: Image.asset(
          'assets/images/logo.png', 
        width: 250, 
        height: 250
        ),
      ),
    );
  }
}
