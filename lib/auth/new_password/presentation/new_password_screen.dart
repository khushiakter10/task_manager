
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:task_manager/auth/log_in/presentation/log_in_screen.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController newConfirmPasswordController =
  TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    newPasswordController.dispose();
    newConfirmPasswordController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      // All validations passed
      final newPassword = newPasswordController.text.trim();
      final confirmPassword = newConfirmPasswordController.text.trim();

      if (newPassword != confirmPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Passwords do not match!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password successfully changed!"),
          backgroundColor: Colors.green,
        ),
      );

      Future.delayed( Duration(milliseconds: 800), () {
        Get.to(() => LogInScreen());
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      'Set Your New Password',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 8),
                     Text(
                      'Create a secure password to protect your\naccount and get started seamlessly!',
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                     SizedBox(height: 40),
                     Text(
                      'New Password',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 8),
                    CustomTextField(
                      controller: newPasswordController,
                      hintText: '*********',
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
                        if (value == null || value.trim().isEmpty) {
                          return 'Password is required';
                        }
                        if (value.trim().length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                     SizedBox(height: 30),
                     Text(
                      'Confirm New Password',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 8),
                    CustomTextField(
                      controller: newConfirmPasswordController,
                      hintText: '*********',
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
                        if (value == null || value.trim().isEmpty) {
                          return 'Confirm password is required';
                        }
                        if (value.trim().length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                     SizedBox(height: 40),
                    CustomWidget(
                      text: 'Continue',
                      onPressed: _resetPassword,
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
