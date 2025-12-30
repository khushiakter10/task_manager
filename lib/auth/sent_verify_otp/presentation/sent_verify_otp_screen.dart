
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:task_manager/auth/log_in/presentation/log_in_screen.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';

class SentVerifyOtpScreen extends StatefulWidget {
  const SentVerifyOtpScreen({super.key});

  @override
  State<SentVerifyOtpScreen> createState() => _SentVerifyOtpScreenState();
}

class _SentVerifyOtpScreenState extends State<SentVerifyOtpScreen> {
  final List<TextEditingController> _controllers =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  String otp = '';

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() {
        _onTextChanged(i);
      });
    }
  }

  void _onTextChanged(int index) {
    final text = _controllers[index].text;

    if (text.isNotEmpty && text.length == 1) {
      // Move to next field if not last
      if (index < _controllers.length - 1) {
        _focusNodes[index + 1].requestFocus();
      }
    } else if (text.isEmpty) {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }


    otp = '';
    for (final controller in _controllers) {
      otp += controller.text;
    }

    setState(() {});
  }

  void _verifyOtp() {
    if (otp.length == 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('OTP Verified: $otp'),
          backgroundColor: const Color(0xFF84C000),
        ),
      );

      Future.delayed( Duration(milliseconds: 800), () {
        Get.to(() =>  LogInScreen());
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
          content: Text('Please enter complete 6-digit OTP'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '6-digit code',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Please enter the code we ve sent to\nmichelle.rivera@example.com',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(6, (index) {
                    final isFilled = _controllers[index].text.isNotEmpty;
                    final hasFocus = _focusNodes[index].hasFocus;

                    return Container(
                      width: 46,
                      height: 46,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7FFEF),
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.19),
                            blurRadius: 3,
                            offset: const Offset(0, 3),
                          ),
                          // Colored shadow on focus/fill
                          if (hasFocus || isFilled)
                            BoxShadow(
                              color: const Color(0xFF84C000).withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Text(
                              '•',
                              style: TextStyle(
                                fontSize: 32,
                                color: isFilled ? Colors.transparent : Color(0XFF6B7280),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          if (isFilled)
                            Center(
                              child: Text(
                                _controllers[index].text,
                                style: const TextStyle(
                                  fontSize: 24,
                                  color: Color(0XFF6B7280),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),


                          TextField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(1),
                            ],
                            style:  TextStyle(
                              fontSize: 24,
                              color: Colors.transparent,
                            ),
                            decoration:  InputDecoration(
                              border: InputBorder.none,
                              counterText: '',
                            ),
                            cursorColor:  Color(0xFF84C000),
                          ),
                        ],
                      ),
                    );
                  }),
                ),

                 SizedBox(height: 40),

                CustomWidget(text: 'Confirm', onPressed: _verifyOtp),

                 SizedBox(height: 20),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        for (final controller in _controllers) {
                          controller.clear();
                        }
                        _focusNodes[0].requestFocus();
                        setState(() {
                          otp = '';
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                            content: Text('Resend OTP clicked'),
                            backgroundColor: Color(0xFF84C000),
                          ),
                        );
                      },
                      child:  Text(
                        'Resend OTP',
                        style: TextStyle(
                          color: Color(0xFF84C000),
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}