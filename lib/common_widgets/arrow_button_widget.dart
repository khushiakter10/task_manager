import 'package:flutter/material.dart';

class ArrowButtonWidget extends StatelessWidget {
  final String title;
  const ArrowButtonWidget({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color:  Color(0XFFF7FFEF),
                border: Border.all(color:  Color(0XFF6B7280)),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.20),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset:  Offset(0, 1), // shadow position
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/arrow-left.png',
                color:  Color(0XFF84C000),
                width: 20,
                height: 20,
              ),
            ),
          ),
        ),
         Text(
           title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF000000),
            fontFamily: 'Poppins',
            fontSize: 16,
            height: 1.5,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}