
import 'package:flutter/material.dart';
import 'package:task_manager/auth/log_in/presentation/log_in_screen.dart';
import 'package:task_manager/auth/verify_email/presentation/verify_email_screen.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController cooperController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible1 = false;
  bool _isPasswordVisible2 = false;
  bool _agreeToTerms = false;
  bool _termsError = false;

  @override
  void dispose() {
    nameController.dispose();
    cooperController.dispose();
    confirmPasswordController.dispose();
    passwordController.dispose();
    addressController.dispose();
    emailAddressController.dispose();
    super.dispose();
  }

  void _continueSignUp() {
    setState(() {
      _termsError = false;
    });

    if (_formKey.currentState!.validate()) {
      if (!_agreeToTerms) {
        setState(() {
          _termsError = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You must agree to the Terms and Conditions'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  VerifyEmailScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 40),

                 Text(
                  'Create Your Account',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: 12),
                 Text(
                  'Join Task Manager today — organize better, work smarter, and stay in control of your day.',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                 SizedBox(height: 40),


                 Text(
                  'First Name',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),
                CustomTextField(
                  controller: nameController,
                  hintText: 'mst: Khushi Akter',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'First name is required';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'Last Name',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),
                CustomTextField(
                  controller: cooperController,
                  hintText: 'e.g. Cooper',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Last name is required';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'Email Address',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),
                CustomTextField(
                  controller: emailAddressController,
                  hintText: 'e.g. kristin.cooper@example.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'Address',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),
                CustomTextField(
                  controller: addressController,
                  hintText: 'e.g. 1234 Elm Street, Springfield, IL',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Address is required';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'Password',
                  style: TextStyle(
                    color: Color(0xFF111827),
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
                  obscureText: !_isPasswordVisible1,
                  trailingIcon: _isPasswordVisible1 ? Icons.visibility : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isPasswordVisible1 = !_isPasswordVisible1;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'Confirm Password',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 8),
                CustomTextField(
                  controller: confirmPasswordController,
                  hintText: '************',
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: !_isPasswordVisible2,
                  trailingIcon: _isPasswordVisible2 ? Icons.visibility : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isPasswordVisible2 = !_isPasswordVisible2;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 20),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _agreeToTerms,
                          activeColor:  Color(0xFF84C000),
                          checkColor: Colors.white,
                          side:  BorderSide(
                            color: Color(0xFF84C000),
                            width: 2.0,
                          ),
                          onChanged: (value) {
                            setState(() {
                              _agreeToTerms = value ?? false;
                              _termsError = false; 
                            });
                          },
                        ),
                         Expanded(
                          child: Text(
                            'I agree to the Terms and Conditions',
                            style: TextStyle(
                              color: Color(0xFF344054),
                              fontFamily: 'Poppins',
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_termsError)
                       Padding(
                        padding: EdgeInsets.only(left: 12, top: 4),
                        child: Text(
                          'You must agree to continue',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                  ],
                ),
                 SizedBox(height: 40),
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey.shade400)),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Or',
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontFamily: 'Poppins',
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey.shade400)),
                  ],
                ),
                 SizedBox(height: 40),

                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                       Text(
                        'Already have an account? ',
                        style: TextStyle(
                          color: Color(0xFF344054),
                          fontFamily: 'Poppins',
                          fontSize: 14,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) =>  LogInScreen()),
                          );
                        },
                        child:  Text(
                          'Log In',
                          style: TextStyle(
                            color: Color(0xFF84C000),
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                 SizedBox(height: 40),

                CustomWidget(
                  text: 'Continue',
                  onPressed: _continueSignUp,
                ),
                 SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}