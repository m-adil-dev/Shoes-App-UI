

import 'package:flutter/material.dart';

class CardProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> card =  [];

  void addProduct(Map<String,dynamic> product){
    card.add(product);
    notifyListeners();
  }

  void removeProduct(Map<String,dynamic> product){
    card.remove(product);
    notifyListeners();
  }

}