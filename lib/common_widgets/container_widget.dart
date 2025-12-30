


import 'package:flutter/material.dart';

class ContainerWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const ContainerWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          image:  DecorationImage(
            image: AssetImage('assets/images/bacroundimage.png'),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 6,
              offset:  Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/developerimage.png', height: 26, width: 26),
               SizedBox(height: 26),
              Text(
                title,
                textAlign: TextAlign.start,
                style:  TextStyle(
                  color: Color(0xFF111827),
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 26),
              Text(
                subtitle,
                textAlign: TextAlign.start,
                style:  TextStyle(
                  color: Color(0xFF6B7280),
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
