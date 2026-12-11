import 'package:foodshare_nepal/pages/dashboard_page.dart';
import 'package:foodshare_nepal/pages/login_page.dart';
import 'package:foodshare_nepal/widgets/my_button_widget.dart';
import 'package:foodshare_nepal/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: 15),
                Image.asset('assets/images/logo.png', width: 110),

                SizedBox(height: 10),

                Text(
                  'Surplus Food Sharing Platform in Nepal',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.green[900]),
                ),

                SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Create an account',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[900],
                    ),
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'One account lets you share surplus food and request meals.',
                ),

                SizedBox(height: 20),

                MyTextFormFieldWidget(
                  controller: nameController,
                  labelText: 'Full Name',
                  errorText: 'Please enter your name',
                ),

                SizedBox(height: 15),

                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: 'Email Address',
                  errorText: 'Please enter your email',
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: 15),

                MyTextFormFieldWidget(
                  controller: phoneController,
                  labelText: 'Phone Number',
                  errorText: 'Please enter your phone number',
                  keyboardType: TextInputType.phone,
                ),

                SizedBox(height: 15),

                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: 'Password',
                  errorText: 'Please enter your password',
                  isObscure: true,
                ),

                SizedBox(height: 20),

                MyButtonWidget(
                  text: 'Register as Member',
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
                    Text('Already have an account?'),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      },
                      child: Text('Log in here'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
