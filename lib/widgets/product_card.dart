import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/cart_provider.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final ProductModel product;


  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    return Align(
      alignment: Alignment.centerLeft,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25)),
        color: Colors.white,
        elevation: 0,
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, "productDetails",arguments: product);
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  // width: 210,
                  constraints: const BoxConstraints(maxWidth: 210),
                  height: 200,
                  decoration: BoxDecoration(
                      color: Color(0xffE3E3E3),
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Image.asset(product.image,width: 130,),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(12)
                              ),
                              width:43,
                              height: 17,
                              child: Text("NEW",style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400
                              ), textAlign: TextAlign.center,),
                            ),
                            Container(
                                decoration: BoxDecoration(
                                    color: Color(0xffFFF0BA),
                                    borderRadius: BorderRadius.circular(12)
                                ),
                                width:43,
                                height: 17,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Icon(Icons.star,color: Colors.orange,size: 13,),
                                      Text("${product.rating}",style: TextStyle(fontSize: 12,color: Colors.orangeAccent),)
                                    ],
                                  ),
                                )
                            ),
                          ],
                        ),
                      ),
                    ],

                  ),
                ),
                SizedBox(height: 10,),
                Text(product.title,style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                ),),
                Text(product.category,style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400
                ),),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("₹ ${product.price}",style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),),
                    SizedBox(width: 80,),
                    GestureDetector(

                      onTap: () {
                        cartProvider.toggleToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Added to cart"),
                            backgroundColor: Colors.green,
                            duration: Duration(milliseconds: 5),
                          ),
                        );
                      },
                      child: Container(
                        width: 47,
                        height: 47,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff416954)
                        ),
                        child: Icon( cartProvider.isInCart(product) ?Icons.check : Icons.add,color: Colors.white,),
                      ),
                    )

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
