import 'package:flutter/material.dart';

class SignaturePad extends StatefulWidget {
  const SignaturePad({super.key});

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  List<Offset> points = <Offset>[];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanEnd: (details) {
        
      },
    );
  }
}