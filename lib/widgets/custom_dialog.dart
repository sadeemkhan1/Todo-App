import 'package:flutter/material.dart';
import 'package:todo_app/widgets/Ui_helper.dart';
import 'package:todo_app/utils/contants/constraints.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;

  const CustomDialog({
    super.key,
    required this.title,
    required this.content,
    required this.confirmText,
    required this.onConfirm,
    this.cancelText = "Cancel",
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UiHelper.customText(
              text: title,
              size: 18,
              color: Constraints.headingText,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            UiHelper.customText(
              text: content,
              size: 14,
              color: Constraints.bodyText,
              fontWeight: FontWeight.normal,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onCancel ?? () => Navigator.pop(context),
                  child: UiHelper.customText(
                    text: cancelText.toUpperCase(),
                    size: 14,
                    color: Constraints.bodyText,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Constraints.buttonColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8))),
                  child: UiHelper.customText(
                    text: confirmText.toUpperCase(),
                    size: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
