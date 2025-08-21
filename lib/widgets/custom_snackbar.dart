import 'package:flutter/material.dart';

import '../main.dart';

void showSnackBar({
  BuildContext? context,
  required String message,
  int seconds = 2,
  Color? bgColor,
}) {
  ScaffoldMessengerState scaffoldMessengerState = ScaffoldMessenger.of(
    navigatorKey.currentState!.context,
  );

  scaffoldMessengerState.hideCurrentSnackBar();

  final snackBar = SnackBar(
    behavior: SnackBarBehavior.floating,
    dismissDirection: DismissDirection.horizontal,
    backgroundColor: bgColor ?? Colors.black,
    duration: Duration(seconds: seconds),
    content: GestureDetector(
      onTap: () {
        hideSnackBar();
      },
      child: Text(
        message,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        textAlign: TextAlign.left,
      ),
    ),
  );
  scaffoldMessengerState
      .showSnackBar(snackBar)
      .closed
      .then((value) => scaffoldMessengerState.clearSnackBars());
}

void hideSnackBar() {
  ScaffoldMessenger.of(
    navigatorKey.currentState!.context,
  ).hideCurrentSnackBar();
}
