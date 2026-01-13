import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import 'widgets/app_dialog.dart';
import 'widgets/loading_dialog.dart';

class DialogHelpers {
  const DialogHelpers._();

  static Future<void> showError(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AppDialog(
        title: title,
        message: message,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('OK', style: AppFonts.body.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  static Future<void> showLoading(
    BuildContext context, {
    String? message,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => LoadingDialog(message: message),
    );
  }
}
