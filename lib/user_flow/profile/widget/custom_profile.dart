

import 'package:flutter/material.dart';

class ProfileOptionTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final double imageHeight;
  final double imageWidth;
  final VoidCallback? onTap;

  const ProfileOptionTile({
    super.key,
    required this.imagePath,
    required this.title,
    this.imageHeight = 30,
    this.imageWidth = 30,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child:

      Container(
        height: 60,
        width: double.infinity,
        margin:  EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
              imagePath,
              height: imageHeight,
              width: imageWidth,
            ),
             SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
                style:  TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
             Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0XFF84C000),
            ),
          ],
        ),
      ),
    );
  }
}
