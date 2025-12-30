
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/auth/log_in/presentation/log_in_screen.dart';
import 'package:task_manager/user_flow/account_setting/presentation/account_setting_screen.dart';
import 'package:task_manager/user_flow/profile/presentation/my_profile_screen.dart';
import 'package:task_manager/user_flow/profile/widget/custom_profile.dart';
import '../../trams_and_condition/presentation/trams_and_condition_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipPath(
                      clipper: BottomCurveClipper(),
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        decoration:  BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/profileimage.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 130,
                      left: MediaQuery
                          .of(context)
                          .size
                          .width / 2 - 60,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 56,
                              backgroundImage:  AssetImage(
                                'assets/images/profilemanimage.png',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      top: 265,
                      left: 0,
                      right: 0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProfileOptionTile(
                            onTap: () {
                              Get.to(() => MyProfileScreen());
                            },
                            imageHeight: 18,
                            imageWidth: 18,
                            imagePath: 'assets/images/editprofile.png',
                            title: 'My Profile',
                          ),
                          ProfileOptionTile(
                            onTap: () {
                              Get.to(() => AccountSettingScreen());
                            },
                            imagePath: 'assets/images/settingimage.png',
                            title: 'Account Setting',
                            imageHeight: 18,
                            imageWidth: 18,
                          ),
                           SizedBox(height: 8),
                           Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'More',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Poppins',
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                           SizedBox(height: 8),
                          ProfileOptionTile(
                            onTap: () {
                              Get.to(() => TramsAndConditionScreen());
                            },
                            imagePath: 'assets/images/tramsconditionimage.png',
                            title: 'Terms & Condition',
                          ),
                          ProfileOptionTile(
                            imagePath: 'assets/images/privecyimage.png',
                            title: 'Privacy policy',
                          ),
                          ProfileOptionTile(
                            imagePath: 'assets/images/supportimage.png',
                            title: 'Help/Support',
                          ),

                          // 🔹 Log Out Option with Dialog
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) =>
                                    AlertDialog(
                                      backgroundColor: Colors.white,
                                      contentPadding:  EdgeInsets
                                          .symmetric(
                                          vertical: 12, horizontal: 12),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(
                                            'assets/images/errorimage.png',
                                            height: 80,
                                          ),
                                           SizedBox(height: 12),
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
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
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
                                                      borderRadius:
                                                      BorderRadius.circular(6),
                                                      border: Border.all(
                                                          color:
                                                           Color(
                                                              0XFF84C000),
                                                          width: 1),
                                                    ),
                                                    child:  Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                        color: Color(
                                                            0XFF84C000),
                                                        fontWeight: FontWeight
                                                            .bold,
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
                                                      builder: (context) =>
                                                          AlertDialog(
                                                            backgroundColor: Colors
                                                                .white,
                                                            contentPadding:
                                                             EdgeInsets
                                                                .all(24),
                                                            content: Column(
                                                              mainAxisSize:
                                                              MainAxisSize.min,
                                                              children: [
                                                                 Text(
                                                                  "Success",
                                                                  style: TextStyle(
                                                                    fontSize: 20,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                  ),
                                                                ),
                                                                 SizedBox(
                                                                    height: 12),
                                                                 Text(
                                                                  'Your account has been deleted\nsuccessfully.',
                                                                  textAlign:
                                                                  TextAlign
                                                                      .center,
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    color:
                                                                    Color(
                                                                        0XFF475569),
                                                                  ),
                                                                ),
                                                                 SizedBox(
                                                                    height: 20),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    Get.to(() =>
                                                                     LogInScreen());
                                                                  },
                                                                  child: Container(
                                                                    width: 90,
                                                                    height: 40,
                                                                    alignment:
                                                                    Alignment
                                                                        .center,
                                                                    decoration: BoxDecoration(
                                                                      color:  Color(
                                                                          0xFF84C000),
                                                                      borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                          6),
                                                                    ),
                                                                    child:  Text(
                                                                      "OK",
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontWeight:
                                                                        FontWeight
                                                                            .bold,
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
                                                      color:
                                                       Color(0XFF84C000),
                                                      borderRadius:
                                                      BorderRadius.circular(6),
                                                    ),
                                                    child:  Text(
                                                      'Confirm',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontWeight: FontWeight
                                                            .bold,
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
                            child: ProfileOptionTile(
                              imagePath: 'assets/images/logoutimage.png',
                              title: 'Log Out',
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),

            ),
          );
        }));
  }
  }


  class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
  Path path = Path();

  path.lineTo(0, size.height - 60);

  path.quadraticBezierTo(
  size.width / 2,
  size.height + 40,
  size.width,
  size.height - 60,
  );

  path.lineTo(size.width, 0);
  path.close();

  return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
  }
