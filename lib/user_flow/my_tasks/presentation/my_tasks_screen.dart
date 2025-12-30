import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/common_widgets/container_widget.dart';
import 'package:task_manager/user_flow/task_details/presentation/task_details_screen.dart';

class MyTasksScreen extends StatefulWidget {
  const MyTasksScreen({super.key});

  @override
  State<MyTasksScreen> createState() => _MyTasksScreenState();
}

class _MyTasksScreenState extends State<MyTasksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/manimage.png',
                    height: 66,
                    width: 66,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello Mojahid',
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          color: Color(0XFF000000),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),
                      Text(
                        'Welcome to Task Manager ',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          color: Color(0XFF000000),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Text(
                'My Tasks',
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Poppins',
                  color: Color(0XFF000000),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),

              ContainerWidget(
                onTap: () {
                  Get.to(() => TaskDetailsScreen());
                },
                title: 'Design Landing Page Header',
                subtitle:
                    'Create a clean, responsive header section with logo,\nnavigation links, and a clear call-to-action button.',
              ),
              SizedBox(height: 12),

              ContainerWidget(
                  onTap: () {
                    Get.to(() => TaskDetailsScreen());
                  },
                title: 'Develop Onboarding Screens',
                subtitle: 'Design a 3-step onboarding flow to introduce users to core app features using illustrations and concise text.'
              ),
              SizedBox(height: 12),

              ContainerWidget(
                title: 'Organize Task Card Components',
                subtitle: 'Build reusable task card UI elements for listing, prioritizing, and editing individual tasks.',
                onTap: () {
                  Get.to(() => TaskDetailsScreen());
                },
              ),


              SizedBox(height: 12),

              ContainerWidget(
                title: 'Prepare Terms & Privacy Pages',
                subtitle: 'Create UI layouts for Terms & Conditions and Privacy Policy using scrollable content and soft brand styling.',
                  onTap: () {
               Get.to(() => TaskDetailsScreen());
                  },
              ),

              SizedBox(height: 12),
              ContainerWidget(
                  onTap: () {
                    Get.to(() => TaskDetailsScreen());
                  },
                title: 'Build Calendar View Layout',
                subtitle: 'Design a visual calendar interface to display upcoming tasks and deadlines with status indicators.'
              ),
            ],
          ),
        ),
      ),
    );
  }
}
