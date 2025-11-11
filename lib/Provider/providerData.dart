import 'package:flutter/widgets.dart';

class providerData extends ChangeNotifier{
int value=0;
increment(){
  value++;
  notifyListeners();
}
dicrement(){
  value--;
  notifyListeners();
}


int? FoodNameTitle; // ✅ এখানে নতুন field

void setSelectedIndex(int index) {
  FoodNameTitle = index;
  notifyListeners();
}

}