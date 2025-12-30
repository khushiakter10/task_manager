
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/user_flow/profile/widget/custom_copy.dart';
import 'package:task_manager/user_flow/profile/widget/custom_profile_edit_.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0XFFFAFBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            children: [
              CustomProfileEdit(
                title: 'My Profile',
                trailingImagePath: 'assets/images/copyimage.png',
                onTrailingIconTap: () {
                  print('Trailing image tapped!');
                },
              ),
               SizedBox(height: 20),

              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 46,
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!) as ImageProvider
                        :  AssetImage('assets/images/profilemanimage.png'),
                  ),
                ),
              ),

               SizedBox(height: 10),
               Text(
                'Shoaib Hossain',
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Poppins',
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 10),

              // CustomCopy widgets
              CustomCopy(
                onTap: () {},
                title: 'Khushi',
                imagePath: 'assets/images/editprofile.png',
              ),
               SizedBox(height: 8),
              CustomCopy(
                onTap: () {},
                title: 'Samaltman@gmail.com',
                imagePath: 'assets/images/addarateimage.png',
              ),
               SizedBox(height: 8),
              CustomCopy(
                onTap: () {},
                title: '1234 Elm Street, Springfield, IL',
                imagePath: 'assets/images/locationimage.png',
              ),
               SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
