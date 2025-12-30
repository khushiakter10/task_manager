

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';
import 'package:task_manager/user_flow/add_task/presentation/add_task_screen.dart';
import 'package:task_manager/user_flow/my_tasks/presentation/my_tasks_screen.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({super.key});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               ArrowButtonWidget(title: 'Tasks Details'),
               SizedBox(height: 30),

              Container(
                padding:  EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      spreadRadius: 2,
                      offset:  Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Task Title Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/boximage.png',
                          height: 16,
                          width: 16,
                        ),
                         SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  [
                            Text(
                              'Task Title',
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                color: Color(0XFF242424),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Design Landing Page Header',
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'Poppins',
                                color: Color(0XFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                     SizedBox(height: 12),
                     Divider(color: Color(0XFF84C000)),
                     SizedBox(height: 12),


                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/boximage.png',
                          height: 16,
                          width: 16,
                        ),
                         SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:  [
                              Text(
                                'Task Description',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  color: Color(0XFF242424),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Create a clean, responsive header section for the landing page. Include logo, navigation menu, search bar, and a primary call-to-action button. Ensure mobile responsiveness and use the brand green color.',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Poppins',
                                  color: Color(0XFF6B7280),
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                     SizedBox(height: 24),
                     Divider(color: Color(0XFF84C000)),
                     SizedBox(height: 24),

                    Row(
                      children: [
                        Container(
                          padding:  EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                          decoration: BoxDecoration(
                            color:  Color(0xFFF7FFEF),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color:  Color(0xFFEF4444), width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset:  Offset(0, 2),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: Colors.white,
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
                                       Text(
                                        'Are you sure you want to\npermanently delete your\naccount? This action cannot be\nundone.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0XFF475569),
                                          fontSize: 12,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                       SizedBox(height: 20),
                                      Row(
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
                                                  border: Border.all(color: Color(0XFF84C000), width: 1),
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
                                                         SizedBox(height: 6),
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
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  'assets/images/deleteimage.png',
                                  height: 15,
                                  width: 15,
                                ),
                                 SizedBox(width: 6),
                                 Text(
                                  'Delete Task',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'Poppins',
                                    color: Color(0XFF111827),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                         SizedBox(width: 8),
                        Container(
                          padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color:  Color(0xFFF7FFEF),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color:  Color(0xFF84C000), width: 1),
                          ),
                          child: Row(
                            children: [
                              Image.asset('assets/images/editimage.png',height: 15,),
                              SizedBox(width: 6,),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => AddTaskScreen());
                                },
                                child: Text(
                                  'Edit Task',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'Poppins',
                                    color: Color(0XFF111827),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )

                            ],
                          )
                        ),
                      ],
                    )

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
