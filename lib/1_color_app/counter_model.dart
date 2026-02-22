//My TODO
import 'package:flutter/material.dart';
import 'package:w4_practice/1_color_app/color_app.dart';

class ColorService extends ChangeNotifier {
  int _redTapcounter = 0;
  int _blueTapcounter = 0;
  //int get count => _counter;
  void increment(CardType type) {
    if (type == CardType.red) {
      _redTapcounter++;
    } else {
      _blueTapcounter++;
    }
    notifyListeners();
  }
}
