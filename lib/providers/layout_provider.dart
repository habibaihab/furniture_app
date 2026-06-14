import 'package:flutter/material.dart';

class LayoutProvider extends ChangeNotifier{

  int currentIndex = 2;

  void changeIndex(int index){
    currentIndex = index;
    notifyListeners();
  }

}