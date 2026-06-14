import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:furniture_app/pages/cart.dart';
import 'package:furniture_app/pages/favourite.dart';
import 'package:furniture_app/pages/home.dart';
import 'package:furniture_app/pages/notifications.dart';
import 'package:furniture_app/pages/profile.dart';
import 'package:furniture_app/providers/layout_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LayoutScreen extends StatelessWidget {
   LayoutScreen({super.key});
  final screens = [
    Notifications(),
    Favourite(),
    Home(),
    Cart(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LayoutProvider>();

    return Scaffold(
      body: IndexedStack(
        index: provider.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Color(0xff2C4939),
          unselectedItemColor: Color(0xff2C4939),
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.inter(
          color: Color(0xff2C4939),
          fontSize: 12,
          fontWeight: FontWeight.w500

        ),
        unselectedLabelStyle:GoogleFonts.inter(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w500

        ),
        currentIndex: provider.currentIndex,
        onTap: provider.changeIndex,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_none),
              activeIcon: Icon(Icons.notifications),
              label: "Notification",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_outline_outlined),
              activeIcon: Icon(Icons.favorite),
              label: "favorites",),
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined),
              activeIcon:Icon(Icons.home) ,
              label: "Home",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined),
              activeIcon: Icon(Icons.shopping_cart),
              label: "Cart",),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline_sharp),
              activeIcon:Icon(Icons.person) ,
              label: "Profile",),
          ]),
    );
  }
}
