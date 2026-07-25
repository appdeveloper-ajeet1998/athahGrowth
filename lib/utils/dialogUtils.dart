import 'package:flutter/material.dart';

class DialogUtils {
  // ✅ Show an error popup
  static void showErrorPopup(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Error", style: TextStyle(color: Colors.red)),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the popup
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  // ✅ Show popup and navigate back to the previous screen
  static void showPopupAndGoBack(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Notice"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the popup
                Navigator.of(context).pop(); // Go back to the previous screen
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
