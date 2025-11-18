import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color? textcolor;
  final VoidCallback? onPressed;
  final Widget? child; // ✅ new parameter

  const CustomButton({
    super.key,
    required this.text,
    this.textcolor,
    this.onPressed,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48), // ✅ full width
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: child ?? Text(text, style: TextStyle(color: textcolor)),
    );
  }
}
