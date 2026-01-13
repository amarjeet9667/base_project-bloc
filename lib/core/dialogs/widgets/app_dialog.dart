import 'package:flutter/material.dart';
import '../../constants/app_fonts.dart';
import '../../constants/app_colors.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String message;
  final List<Widget> actions;

  const AppDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title, style: AppFonts.h1),
      content: Text(message, style: AppFonts.body),
      backgroundColor: AppColors.scaffold,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      actions: actions,
    );
  }
}
