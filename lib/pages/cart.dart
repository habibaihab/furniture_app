import 'package:flutter/material.dart';
import 'package:furniture_app/models/product_model.dart';
import 'package:furniture_app/pages/check_out.dart';
import 'package:furniture_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_Text.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {

  Map<ProductModel , bool> selectedItems = {};

  bool hasSelectedItem(){
    return selectedItems.values.any((element) => element,);
  }
  @override
  Widget build(BuildContext context) {
    final cartProv =  context.watch<CartProvider>();
    return Scaffold(
    backgroundColor: Colors.grey[50],
    appBar: AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 4,
      shadowColor: Colors.black45,
      title:CustomText(text:"Cart", fontSize: 26, fontWeight: FontWeight.bold, color: 0xff2C4939),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Icon(Icons.shopping_cart,size: 25,color: Colors.red,),
        )
      ],
    ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartProv.cartProducts.length,
              itemBuilder: (context, index) {
                final product = cartProv.cartProducts[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        offset: const Offset(0, 5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedItems[product] ?? false,
                        activeColor: const Color(0xff416954),
                        onChanged: (value) {
                          setState(() {
                            selectedItems[product] = value!;
                          });
                        },
                      ),

                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: const Color(0xffE3E3E3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                            product.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    product.category,
                                    style: TextStyle(color: Colors.grey.shade600),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    "₹ ${product.price}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff416954),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      onPressed: () {
                                        cartProv.decreaseQty(product);
                                      },
                                      icon: const Icon(Icons.remove_circle_outline),
                                    ),

                                    Text(
                                      "${cartProv.getQty(product)}",
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),

                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      onPressed: () {
                                        cartProv.increaseQt(product);
                                      },
                                      icon: const Icon(Icons.add_circle_outline),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  "Total: ₹ ${product.price * cartProv.getQty(product)}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff416954),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                    ],

                  ),

                );
              },

            ),
          ),
          if (hasSelectedItem())
            InkWell(
              onTap: () {
                final selected = cartProv.cartProducts
                    .where((p) => selectedItems[p] == true)
                    .toList();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CheckOut(selectedItems: selected),
                  ),
                );
                // Navigator.pushNamed(context, "checkOut",arguments: selected);
              },
              child: Container(
                margin: EdgeInsets.all(30),
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xff416954),
                  borderRadius: BorderRadius.circular(25)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text(
                      "Proceed to checkout",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Total Price: ₹ ${cartProv.getTotalPrice(selectedItems)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      )
    );
  }
}
