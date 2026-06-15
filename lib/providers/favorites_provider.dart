import 'package:flutter/material.dart';
import 'package:furniture_app/models/product_model.dart';

class FavoritesProvider extends ChangeNotifier{

  List<ProductModel>favoritesProducts = [];

  List<ProductModel> get favorites => favoritesProducts;

  void toggleFavorite(ProductModel product){
    if(favoritesProducts.contains(product)){
      favoritesProducts.remove(product);
    }else{
      favoritesProducts.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(ProductModel pro){
    return favoritesProducts.contains(pro);
  }

}