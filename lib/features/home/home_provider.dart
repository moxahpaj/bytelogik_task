import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int count = 1;
  bool isLoading = false;

  ///--Functions
  setLoader(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  decrease() {
    if (count > 1) {
      count--;
      notifyListeners();
    }
  }

  increase() {
    count++;
    notifyListeners();
  }

  reset() {
    count = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
