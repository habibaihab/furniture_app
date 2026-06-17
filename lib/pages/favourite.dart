import 'package:flutter/material.dart';
import 'package:furniture_app/providers/cart_provider.dart';
import 'package:furniture_app/providers/favorites_provider.dart';
import 'package:furniture_app/widgets/product_card.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_Text.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    final favProvider = context.watch<FavoritesProvider>();
    final cartProvider = context.watch<CartProvider>();
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shadowColor: Colors.black45,
        title:CustomText(text:"Favorites Items", fontSize: 26, fontWeight: FontWeight.bold, color: 0xff2C4939),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.favorite,size: 25,color: Colors.red,),
          )
        ],
      ),
      body: favProvider.favoritesProducts.isEmpty
          ? const Center(
        child: Text(
          "No favorites yet",
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favProvider.favoritesProducts.length,
        itemBuilder: (context, index) {
          final product = favProvider.favoritesProducts[index];

          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, "productDetails",arguments: product);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: const Color(0xffE3E3E3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Image.asset(
                          product.image,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.category,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "₹ ${product.price}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff416954),
                          ),
                        ),
                      ],
                    ),
                  ),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.end,
                   children: [
                     IconButton(
                       onPressed: () {
                         favProvider.toggleFavorite(product);
                       },
                       icon: const Icon(
                         Icons.favorite,
                         color: Colors.red,
                         size: 26,
                       ),
                     ),
                     ElevatedButton(
                       style: ElevatedButton.styleFrom(
                         padding: EdgeInsets.symmetric(horizontal: 15,vertical: 1),
                         backgroundColor: Color(0xff416954),
                         foregroundColor: Colors.white,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15))
                       ),
                         onPressed: (){
                         cartProvider.toggleToCart(product);
                         },
                         child: Text(cartProvider.isInCart(product) ?"Added ✓" : "Add To Cart"))
                   ],
                 )

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
