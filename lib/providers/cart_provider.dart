import 'package:flutter/widgets.dart';
import 'package:furniture_app/models/product_model.dart';

class CartProvider extends ChangeNotifier{
  List<ProductModel> cartProducts = [];

  double totalAmount = 0;

  Map<ProductModel , int> quantities = {};

  void toggleToCart(ProductModel product){
    if(cartProducts.contains(product)){
      cartProducts.remove(product);
    }else{
      cartProducts.add(product);
    }
    notifyListeners();
  }
  bool isInCart(ProductModel pro){
    return cartProducts.contains(pro);
  }
  void increaseQt(ProductModel pro){
    quantities[pro] = (quantities[pro]??1) + 1 ;
    notifyListeners();
  }

  void decreaseQty(ProductModel product) {
    if (quantities[product] != null && quantities[product]! > 1) {
      quantities[product] = quantities[product]! - 1;
    } else {
      cartProducts.remove(product);
      quantities.remove(product);
    }
    notifyListeners();
  }
  int getQty(ProductModel product) {
    return quantities[product] ?? 1;
  }


  double getTotalPrice(Map<ProductModel,bool>selectedItems){
    double total = 0;
    for(var pro in cartProducts){
      if(selectedItems[pro] == true){
        total += pro.price *getQty(pro);
      }
    }
    totalAmount =total;
    return total;
  }

  void clearSelectedItems(List<ProductModel>items){
    for(var item in items){
      cartProducts.remove(item);
      quantities.remove(item);
    }
    notifyListeners();
  }

  }