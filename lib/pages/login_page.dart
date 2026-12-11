import 'package:foodshare_nepal/pages/dashboard_page.dart';
import 'package:foodshare_nepal/pages/signup_page.dart';
import 'package:foodshare_nepal/widgets/my_button_widget.dart';
import 'package:foodshare_nepal/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 40),
                  Image.asset('assets/images/logo.png', width: 120),
                  SizedBox(height: 15),
                  Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[900],
                    ),
                  ),

                  SizedBox(height: 8),
                  Text(
                    'Log in to continue sharing and collecting surplus food.',
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),

                  MyTextFormFieldWidget(
                    controller: emailController,
                    labelText: 'Email Address',
                    errorText: 'Please enter your email',
                    keyboardType: TextInputType.emailAddress,
                  ),

                  SizedBox(height: 30),

                  MyTextFormFieldWidget(
                    controller: passwordController,
                    labelText: 'Password',
                    errorText: 'Please enter your password',
                    isObscure: true,
                  ),

                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                      ),
                      Text('Remember me'),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text('Forgot Password?'),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  MyButtonWidget(
                    text: 'Login',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DashboardPage(),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Dont have an account?"),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        },
                        child: Text('Register here'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
