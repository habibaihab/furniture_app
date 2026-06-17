import 'package:flutter/material.dart';
import 'package:furniture_app/pages/home.dart';
import 'package:furniture_app/pages/onboarding.dart';
import 'package:furniture_app/pages/product_details.dart';
import 'package:furniture_app/providers/cart_provider.dart';
import 'package:furniture_app/providers/favorites_provider.dart';
import 'package:furniture_app/providers/layout_provider.dart';
import 'package:furniture_app/providers/num_of_items.dart';
import 'package:furniture_app/widgets/layout_screen.dart';
import 'package:provider/provider.dart';


void main() {

  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_)=>LayoutProvider(),),
          ChangeNotifierProvider(create: (_)=>NumOfItems(),),
          ChangeNotifierProvider(create:(_)=> FavoritesProvider()),
          ChangeNotifierProvider(create:(_)=> CartProvider()),

        ],
      child: MyApp(),
    )
    //   ChangeNotifierProvider(
    //     create: (_)=>LayoutProvider(),
    // child: MyApp(),)

  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: Onboarding(),
      routes:{
        "layout": (context) =>  LayoutScreen(),
        "productDetails": (context)=>ProductDetails(),
        // "checkOut": (context)=>CheckO(),
      },
    );
  }
}

