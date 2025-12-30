import 'package:flutter/material.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';

class TramsAndConditionScreen extends StatefulWidget {
  const TramsAndConditionScreen({super.key});

  @override
  State<TramsAndConditionScreen> createState() =>
      _TramsAndConditionScreenState();
}

class _TramsAndConditionScreenState extends State<TramsAndConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArrowButtonWidget(title: 'Terms & Condition'),
              SizedBox(height: 30),

              Text(
                'Terms & Condition',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Welcome to the Task Manager App. By accessing or using this application, you agree to the following\nterms and conditions:',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),

              Text(
                '1. Use of the App',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                ' This app is designed to help users create, manage, \nand track personal or professional tasks efficiently.\nBy using the app, you agree to use it responsibly \nand only for lawful purposes.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),
              Text(
                '2. Accuracy of Information',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                ' All tasks, notes, and other information entered by \nthe user are stored securely. While we strive to \nmaintain accurate task management \nfunctionality, the app is not responsible for missed\ndeadlines, incorrect entries, or user-generated\nerrors.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),
              Text(
                '3. User Responsibility',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                ' Users are solely responsible for managing their\n tasks, reminders, and any personal or professional\n outcomes related to the completion or non-\ncompletion of tasks created within the app.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,

                ),
              ),
              SizedBox(height: 25),
              Text(
                '4.Data Collection',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'We respect your privacy. The Task Manager App\n may collect limited personal data (such as name,\n email, and usage patterns) solely for improving \nuser experience. No data is shared with third\n parties without user consent.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),
              Text(
                '5. Limitation of Liability',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),
              Text(
                'We are not liable for any loss of productivity,\n missed deadlines, or damages resulting from your\n use of the app. The app is a productivity tool and\n should be used at your discretion. ',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),
              Text(
                '6.Third-Party Links',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),
              Text(
                'If the app connects to any third-party tools (e.g.,\n calendar, email), we are not responsible for their\n data policies or service availability. Use of such\n services is subject to their respective terms.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 25),
              Text(
                '7.Changes to Terms',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),

              Text(
                'We reserve the right to update these Terms &\n Conditions at any time. Continued use of the\n app following any changes will constitute your\n acceptance of those revised terms.',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


