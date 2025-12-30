

import 'package:flutter/material.dart';

class CustomWidget extends StatelessWidget {
  final String text;
  final String? image; // optional image path
  final VoidCallback onPressed;

  const CustomWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF84C000),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (image != null && image!.trim().isNotEmpty) ...[
                const SizedBox(width: 12),
                Image.asset(
                  image!,
                  width: 24,
                  height: 24,
                  color: Colors.white,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}