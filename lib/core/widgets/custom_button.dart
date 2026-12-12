import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onPressed, required this.text, this.loading = false});
  final VoidCallback onPressed;
  final String text;
    final bool loading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: loading ? null : onPressed, child: loading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(text));
  }
}
