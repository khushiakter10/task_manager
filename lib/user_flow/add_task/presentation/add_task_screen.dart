import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/user_flow/my_tasks/presentation/my_tasks_screen.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor:  Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24,vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArrowButtonWidget(title: 'Add Task' ),
              SizedBox(height: 30),
              Text('Task Title',style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Color(0XFF111827)),),
              SizedBox(height: 10),



              Container(
                width: double.infinity,
                padding:  EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFF7FFEF),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: Text(
                  'e.g. Design Landing Page Header',
                  style:  TextStyle(
                    fontSize: 16,
                    color: Color(0XFF6B7280),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text('Description',style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'Poppins',color: Color(0XFF111827)),),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding:  EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFF7FFEF),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'e.g. Include logo, navigation, and CTA\nbutton with brand color',
                      style:  TextStyle(
                        fontSize: 16,
                        color: Color(0XFF6B7280),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Image.asset('assets/images/endimage.png',height: 14,width: 14,)

                      ],
                    )
                  ],
                )


              ),
              SizedBox(height: 30),

              CustomWidget(
                text: 'Save Task',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/errorimage.png',
                            height: 80,
                          ),
                           Text(
                            'Warning',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                           SizedBox(height: 12),
                           Text( 'Are you sure you want to\npermanently delete your\naccount? This action cannot be\nundone.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0XFF475569),
                              fontSize: 12,
                              fontFamily: 'Poppins',
                            ),
                          ),
                           SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color:  Color(0XFF84C000), width: 1),
                                    ),
                                    child:  Text(
                                      'Cancel',
                                      style: TextStyle(
                                        color: Color(0XFF84C000),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),

                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        backgroundColor: Colors.white,
                                        contentPadding:  EdgeInsets.all(24),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                             Text(
                                              "Success",
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                             SizedBox(height: 12),
                                             Text(
                                              'Your account has been deleted\nsuccessfully.',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0XFF475569),
                                              ),
                                            ),
                                             SizedBox(height: 20),
                                            GestureDetector(
                                              onTap: () {
                                                Get.to(() => MyTasksScreen());
                                              },
                                              child: Container(
                                                width: 90,
                                                height: 40,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color:  Color(0xFF84C000),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                                child:  Text(
                                                  "OK",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color:  Color(0XFF84C000),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child:  Text(
                                      'Confirm',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
