import 'package:flutter/material.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';

class AccountSettingScreen extends StatefulWidget {
  const AccountSettingScreen({super.key});

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor:  Color(0XFFFAFBF9),
       body: SafeArea(
         child: SingleChildScrollView(
           padding: EdgeInsets.symmetric(horizontal: 24,vertical: 24),
           child: Column(
             children: [
               ArrowButtonWidget(title: 'Account Setting'),
               SizedBox(height: 30),
               Container(
                 height: 60,
                 width: double.infinity,
                 padding:  EdgeInsets.symmetric(horizontal: 16),
                 decoration: BoxDecoration(
                   color:  Color(0xFFFFFFFF),
                   borderRadius: BorderRadius.circular(6),
                   boxShadow: [
                     BoxShadow(
                       color: Colors.black.withOpacity(0.1),
                       blurRadius: 6,
                       offset:  Offset(0, 3),
                     ),
                   ],
                 ),
                 child: Row(
                   children: [
                     Image.asset(
                      'assets/images/lockimage.png',height: 20,
                     ),
                      SizedBox(width: 8),
                     Text(
                       'Change Password',
                       style:  TextStyle(
                         fontSize: 14,
                         fontWeight: FontWeight.w600,
                         color: Colors.black,
                       ),
                     ),
                      Spacer(),
                      Icon(
                       Icons.arrow_forward_ios,
                       size: 16,
                       color: Color(0XFF84C000),
                     ),
                   ],
                 ),
               ),
               SizedBox(height: 8),

               Container(
                 height: 60,
                 width: double.infinity,
                 padding:  EdgeInsets.symmetric(horizontal: 16),
                 decoration: BoxDecoration(
                   color:  Color(0xFFFFFFFF),
                   borderRadius: BorderRadius.circular(6),
                   boxShadow: [
                     BoxShadow(
                       color: Colors.black.withOpacity(0.1),
                       blurRadius: 6,
                       offset:  Offset(0, 3),
                     ),
                   ],
                 ),
                 child: Row(
                   children: [
                     Image.asset(
                       'assets/images/imagedelete.png',height: 34,
                     ),

                     Text(
                       'Delete Account',
                       style:  TextStyle(
                         fontSize: 14,
                         fontWeight: FontWeight.w600,
                           color: Color(0XFFFF0000)
                       ),
                     ),
                      Spacer(),
                      Icon(
                       Icons.arrow_forward_ios,
                       size: 16,
                       color: Color(0XFFFF0000),
                     ),
                   ],
                 ),
               ),
             ],
           ),
         ),
       ),
    );
  }
}
