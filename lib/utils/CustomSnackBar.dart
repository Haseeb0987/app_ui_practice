import 'package:flutter/material.dart';

enum SnackBarType { warning, info, error, success }

class CustomSnackBar {
  static void show(BuildContext context, String message, SnackBarType type) {
    final colors = _getColors(type);
    final icon = _getIcon(type);

    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(icon, color: colors['text']),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: colors['text'],
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: colors['background'],
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      elevation: 2,
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static Map<String, Color> _getColors(SnackBarType type) {
    switch (type) {
      case SnackBarType.warning:
        return {
          'background': const Color(0xFFFFF8D6),
          'text': const Color(0xFF8A6D00),
        };
      case SnackBarType.info:
        return {
          'background': const Color(0xFFD9ECFF),
          'text': const Color(0xFF0A4D8C),
        };
      case SnackBarType.error:
        return {
          'background': const Color(0xFFFFE3E3),
          'text': const Color(0xFF8A1C1C),
        };
      case SnackBarType.success:
        return {
          'background': const Color(0xFFDFFFE2),
          'text': const Color(0xFF0B6B29),
        };
    }
  }

  static IconData _getIcon(SnackBarType type) {
    switch (type) {
      case SnackBarType.warning:
        return Icons.warning_amber_rounded;
      case SnackBarType.info:
        return Icons.info_outline;
      case SnackBarType.error:
        return Icons.error_outline;
      case SnackBarType.success:
        return Icons.check_circle_outline;
    }
  }
}
