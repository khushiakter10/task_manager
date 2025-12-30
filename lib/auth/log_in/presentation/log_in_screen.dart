
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:task_manager/auth/sign_up/presentation/sign_up_screen.dart';
import 'package:task_manager/bottomnavigation_bar.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';


class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool rememberMe = false;
  bool _isPasswordVisible = false;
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
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 50),


                 Text(
                  'Welcome Back!',
                  style: TextStyle(
                    color: Color(0XFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                 SizedBox(height: 12),

                 Text(
                  'Stay productive and take control of your tasks.',
                  style: TextStyle(
                    color: Color(0XFF6B7280),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                  ),
                ),

                 SizedBox(height: 30),


                 Text(
                  'Email Address',
                  style: TextStyle(
                    color: Color(0XFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),

                CustomTextField(
                  controller: emailController,
                  hintText: 'michelle.rivera@example.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    return null;
                  },
                ),

                 SizedBox(height: 20),


                 Text(
                  'Password',
                  style: TextStyle(
                    color: Color(0XFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),

                CustomTextField(
                  controller: passwordController,
                  hintText: '************',
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: !_isPasswordVisible,
                  trailingIcon: _isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    return null;
                  },
                ),

                 SizedBox(height: 16),

                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      activeColor: const Color(0XFF84C000),
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value ?? false;
                        });
                      },
                    ),
                     Text(
                      'Remember me',
                      style: TextStyle(
                        color: Color(0XFF344054),
                        fontFamily: 'Poppins',
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                 SizedBox(height: 20),

                // OR Divider
                Row(
                  children:  [
                    Expanded(
                      child: Divider(
                          color: Color(0xff64748B),
                          thickness: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Or',
                        style: TextStyle(
                          color: Color(0XFF0A0E23),
                          fontFamily: 'Poppins',
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Color(0xff64748B),
                          thickness: 1),
                    ),
                  ],
                ),

                 SizedBox(height: 30),


                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                     Text(
                      'Don’t have an account? ',
                      style: TextStyle(
                        color: Color(0XFF344054),
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                    ),

                  InkWell(
                    onTap: () {
                      Get.to(() => SignUpScreen());
                    },
                    child:   Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Color(0XFF84C000),
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                  ],
                ),

                 SizedBox(height: 30),

                CustomWidget(
                  text: 'Log In',
                  image: '',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      debugPrint('Email: ${emailController.text}');
                      debugPrint('Password: ${passwordController.text}');

                      Get.to(() =>BottomnavigationBar());
                    }
                  },
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}


