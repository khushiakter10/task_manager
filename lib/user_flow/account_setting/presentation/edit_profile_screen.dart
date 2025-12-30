
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/common_widgets/arrow_button_widget.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';
import 'package:task_manager/common_widgets/custom_textformfield.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    nameController.dispose();
    lastNameController.dispose();
    emailAddressController.dispose();
    addressController.dispose();
    super.dispose();
  }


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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArrowButtonWidget(title: 'Edit Profile'),
               SizedBox(height: 30),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!) as ImageProvider
                          :  AssetImage(
                        'assets/images/editimageprofile.png',
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            child: Transform.scale(
                                scale: 0.60,
                                child: Image.asset('assets/images/galleryimage.png',))

                        ),
                      ),
                    ),
                  ],
                ),
              ),
               SizedBox(height: 30),

               Text(
                'First Name',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 6),
              CustomTextField(
                controller: nameController,
                hintText: 'mst: Khushi Akter',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'First name is required';
                  }
                  return null;
                },
              ),
               SizedBox(height: 24),

               Text(
                'Last Name',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 6),
              CustomTextField(
                controller: lastNameController,
                hintText: 'e.g. Cooper',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Last name is required';
                  }
                  return null;
                },
              ),
               SizedBox(height: 24),

               Text(
                'Email Address',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 6),
              CustomTextField(
                controller: emailAddressController,
                hintText: 'e.g. kristin.cooper@example.com',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email is required';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                      .hasMatch(value)) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
               SizedBox(height: 24),


               Text(
                'Address',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 6),
              CustomTextField(
                controller: addressController,
                hintText: 'e.g. 1234 Elm Street, Springfield, IL',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Address is required';
                  }
                  return null;
                },
              ),
               SizedBox(height: 24),


              CustomWidget(
                text: 'Update',
                onPressed: () {
                  print('Profile Updated!');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
