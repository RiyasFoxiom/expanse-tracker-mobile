
import 'package:flutter/material.dart';
import 'package:test_interview/core/extensions/string_ext.dart';
import 'package:test_interview/presentation/widget/app_text.dart';


enum MessageType { error, success, warning, copyColor }


void snackBar(BuildContext context,
    {required String message, MessageType type = MessageType.error}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: _getColor(type),
      content: AppText(message.upperFirst,
          color: Colors.white, maxLines: 2, size: 13,)));
}

Color _getColor(MessageType type) {
  if (type == MessageType.error) {
    return Colors.red[600]!;
  } else if (type == MessageType.success) {
    return Colors.green[600]!;
  } else if (type == MessageType.copyColor) {
    return Colors.green[600]!;
  }
  return Colors.black;
}