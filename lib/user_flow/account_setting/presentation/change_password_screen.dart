

import 'package:flutter/material.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _updatePassword() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password updated successfully!')),
      );
      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ArrowButtonWidget(title: 'Change Password'),
                 SizedBox(height: 30),

                 Text(
                  'Current Password',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: 6),
                CustomTextField(
                  controller: currentPasswordController,
                  hintText: '**********',
                  obscureText: !_isCurrentPasswordVisible,
                  trailingIcon: _isCurrentPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isCurrentPasswordVisible = !_isCurrentPasswordVisible;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Current password is required';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),


                 Text(
                  'New Password',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: 6),
                CustomTextField(
                  controller: newPasswordController,
                  hintText: '**********',
                  obscureText: !_isNewPasswordVisible,
                  trailingIcon: _isNewPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isNewPasswordVisible = !_isNewPasswordVisible;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'New password is required';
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
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: 6),
                CustomTextField(
                  controller: confirmPasswordController,
                  hintText: '**********',
                  obscureText: !_isConfirmPasswordVisible,
                  trailingIcon: _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  onTrailingIconPressed: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 30),

                CustomWidget(
                  text: 'Update',
                  onPressed: _updatePassword,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
