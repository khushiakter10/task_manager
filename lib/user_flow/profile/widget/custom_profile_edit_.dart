import 'package:flutter/material.dart';

class CustomProfileEdit extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onTrailingIconTap;
  final String? trailingImagePath;

  const CustomProfileEdit({
    super.key,
    required this.title,
    this.onBack,
    this.onTrailingIconTap,
    this.trailingImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: onBack ?? () => Navigator.pop(context),
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: const Color(0XFFF7FFEF),
                  border: Border.all(color: const Color(0XFF6B7280)),
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.20),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/images/arrow-left.png',
                  color: const Color(0XFF84C000),
                  width: 20,
                  height: 20,
                ),
              ),
            ),
          ),

          Text(
            title,
            textAlign: TextAlign.center,
            style:  TextStyle(
              color: Color(0xFF84C000),
              fontFamily: 'Poppins',
              fontSize: 16,
              height: 1.5,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (trailingImagePath != null)
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: onTrailingIconTap,
                child: Container(
                  height: 31,
                  width: 31,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.white,
                    border: Border.all(color: Colors.black)
                  ),
                  child: Image.asset(
                    trailingImagePath!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
