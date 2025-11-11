import 'package:ecommerce_fruit/Product.dart';
import 'package:flutter/cupertino.dart';

class Favorite_Provider extends ChangeNotifier{
final List<Product> _Favorites=[];
List<Product> get Favorite =>_Favorites;
void addList(Product product) {
  if (!_Favorites.contains(product)) {
    _Favorites.add(product);
    notifyListeners();
  }
}
void removeList(Product product) {
  _Favorites.remove(product);
  notifyListeners();
}
}