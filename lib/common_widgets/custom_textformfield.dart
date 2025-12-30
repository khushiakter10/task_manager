
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String? leadingIcon;
  final IconData? trailingIcon;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;
  final VoidCallback? onTrailingIconPressed;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.leadingIcon,
    this.trailingIcon,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
    this.onTrailingIconPressed,
    this.controller,
    this.keyboardType,
    this.validator,
    this.focusNode,
    this.onChanged,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        focusNode: focusNode,
        onChanged: onChanged,
        textInputAction: textInputAction,
        onFieldSubmitted: onFieldSubmitted,
        cursorColor: Colors.pink,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0XFFF7FFEF),
          contentPadding:
          const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0XFF6B7280),
          ),


          prefixIcon: leadingIcon != null
              ? Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              leadingIcon!,
              width: 20,
              height: 20,
            ),
          )
              : null,


          suffixIcon: trailingIcon != null
              ? IconButton(
            onPressed: onTrailingIconPressed,
            icon: Icon(
              trailingIcon,
              color: Colors.grey,
            ),
          )
              : null,

          border: _border(),
          enabledBorder: _border(),
          focusedBorder: _border(),
          errorBorder: _border(),
          focusedErrorBorder: _border(),
        ),
      ),
    );
  }

  OutlineInputBorder _border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(
        color: Colors.transparent,
        width: 1,
      ),
    );
  }
}
