import 'package:ecommerce_fruit/Product.dart';
import 'package:flutter/material.dart';

class Busket_Provider extends ChangeNotifier{
  List<Product>_Adds=[];
  List<Product> get Add =>_Adds;
void addList(Product product){
  if(!_Adds.contains(product)){
  _Adds.add(product);
    notifyListeners();
  }
}
  void removeList(Product product){
      _Adds.remove(product);
      notifyListeners();
  }
}