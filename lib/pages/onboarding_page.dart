import 'package:foodshare_nepal/pages/login_page.dart';
import 'package:foodshare_nepal/widgets/my_button_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int index = 0;

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  void next() {
    if (index < 2) {
      setState(() {
        index++;
      });
    } else {
      goToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsGeometry.all(24),
          child: Column(
            children: [
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: TextButton(
                  onPressed: goToLogin,
                  child: Text(
                    'Skip',
                    style: TextStyle(color: Colors.green[900], fontSize: 16),
                  ),
                ),
              ),

              SizedBox(height: 20),
              if (index == 0)
                ClipOval(
                  child: SizedBox(
                    height: 220,
                    width: 220,
                    child: Image.asset(
                      'assets/images/onboarding1.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else if (index == 1)
                ClipOval(
                  child: SizedBox(
                    height: 220,
                    width: 220,
                    child: Image.asset(
                      'assets/images/onboarding2.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else
                ClipOval(
                  child: SizedBox(
                    height: 220,
                    width: 220,
                    child: Image.asset(
                      'assets/images/onboarding3.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              SizedBox(height: 16),

              Text(
                index == 0
                    ? 'Connect with  your community and help reduce food waste through food sharing.'
                    : index == 1
                    ? 'Have extra food? Share it with others instead of throwing it away.'
                    : 'Discover available surplus food near you and request it easily.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),

              SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: i == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: i == index ? Colors.green[900] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                }),
              ),
              SizedBox(height: 32),

              MyButtonWidget(text: index == 2 ? 'Get Started' : 'Next',
              onPressed: next,
              )
            ],
          ),
        ),
      ),
    );
  }
}
