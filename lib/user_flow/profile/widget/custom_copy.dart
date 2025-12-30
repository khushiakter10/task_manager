import 'package:flutter/material.dart';

class CustomCopy extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String imagePath;

  const CustomCopy({
    super.key,
    required this.onTap,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset:  Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Image.asset(
                imagePath,
                height: 24,
              ),
               SizedBox(width: 8),
              Container(
                height: 22,
                width: 2,
                color:  Color(0XFF84C000),
              ),
               SizedBox(width: 8),
              Text(
                title,
                style:  TextStyle(
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
