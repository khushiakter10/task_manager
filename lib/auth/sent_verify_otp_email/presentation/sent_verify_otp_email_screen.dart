

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:task_manager/auth/verify_otp/presentation/verify_otp_screen.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';

class SentVerifyOtpEmailScreen extends StatefulWidget {
  const SentVerifyOtpEmailScreen({super.key});

  @override
  State<SentVerifyOtpEmailScreen> createState() => _SentVerifyOtpEmailScreenState();
}

class _SentVerifyOtpEmailScreenState extends State<SentVerifyOtpEmailScreen> {
  final TextEditingController emailAddressController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailAddressController.dispose();
    super.dispose();
  }
  void _sendVerificationCode() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Verification code sent to ${emailAddressController.text}',
          ),
          backgroundColor: const Color(0xFF84C000),
        ),
      );


      Future.delayed( Duration(milliseconds: 800), () {
        Get.to(() => VerifyOtpScreen(
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - 100,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      'Verify Your Email',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                     SizedBox(height: 16),

                     Text(
                      'We ll send a verification code to this email to\nconfirm your account.',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),

                     SizedBox(height: 40),

                     Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Email Address',
                        style: TextStyle(
                          color: Color(0xFF111827),
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                     SizedBox(height: 8),

                    SizedBox(
                      width: double.infinity,
                      child: CustomTextField(
                        controller: emailAddressController,
                        hintText: 'michelle.rivera@example.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email is required';
                          }
                          if (!RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value.trim())) {
                            return 'Enter a valid email address';
                          }
                          return null;
                        },
                      ),
                    ),

                     SizedBox(height: 60),

                    SizedBox(
                      width: double.infinity,
                      child: CustomWidget(
                        text: 'Send OTP',
                        onPressed: _sendVerificationCode,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
