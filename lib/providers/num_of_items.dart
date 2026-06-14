import 'package:flutter/material.dart';

class NumOfItems extends ChangeNotifier{

  int numOfItems = 1;

  void addItem(){
    numOfItems++;
    notifyListeners();

  }
  void removeItem(){
    numOfItems--;
    notifyListeners();

  }
}