import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:furniture_app/models/product_model.dart';
import 'package:furniture_app/providers/favorites_provider.dart';
import 'package:furniture_app/providers/num_of_items.dart';
import 'package:furniture_app/widgets/custom_Text.dart';
import 'package:provider/provider.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {

  int selectedColorIndex = 0;
  final List<Color> colors = [
    Colors.grey,
    Colors.brown,
    Colors.red,
  ];
  @override
  Widget build(BuildContext context) {
    final countProvider = context.watch<NumOfItems>();
    final numbs = countProvider.numOfItems;
    final product = ModalRoute.of(context)!.settings.arguments as ProductModel;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffE3E3E3),
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 52,
                height: 52,
                decoration:BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white
                ),
                child: Icon(Icons.arrow_back_ios_new_sharp,color: Color(0xff416954),),
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration:BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white
              ),
              child: Consumer<FavoritesProvider>(
                builder: (context, value, child) {
                  return IconButton(onPressed: (){
                    value.toggleFavorite(product);
                  }, icon: value.isFavorite(product)?
                  Icon(Icons.favorite,color: Color(0xff416954)): Icon(Icons.favorite_outline_outlined,color: Color(0xff416954),));
              },)
            )
          ],

        ),
      ),
      body: Column(
        spacing: 30,
        children: [
          Container(
            width: double.infinity,
            height: 400,
            decoration: BoxDecoration(
              color: Color(0xffE3E3E3),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                      child: Image.asset(product.image)),
                  Positioned(
                    bottom: 50,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Image.asset(
                        "assets/images/Ellipse 4.png",
                        width: 320,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 33,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.swap_horiz, size: 25),
                      ),
                    ),
                  ),
                  Positioned(
                      bottom: 15,
                      left: 0,
                      right: 0,
                      child: Center(child: CustomText(text: "360°", fontSize: 12, fontWeight: FontWeight.bold, color: 0xff416954)))
                ],
              )
            ),
          ),
          // SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(text: product.title, fontSize: 20, fontWeight: FontWeight.bold, color: 0xff416954),
                    Container(
                        decoration: BoxDecoration(
                            color: Color(0xffFFF0BA),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        width:50,
                        height: 20,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Center(child: Icon(Icons.star,color: Colors.orange,size: 15,)),
                              Center(child: Text("${product.rating}",style: TextStyle(fontSize: 14,color: Colors.orangeAccent),))
                            ],
                          ),
                        )
                    ),
                  ],
                ),
                CustomText(text: product.category, fontSize: 18, fontWeight: FontWeight.w400, color: 0xff8E8E8E),
                Text.rich(
                  TextSpan(
                    text: product.description,
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w400,
                        color: Color(0xff8E8E8E)
                    ),
                      children: [
                      TextSpan(
                          text:" Read more",
                        style: TextStyle(
                          color: Color(0xff416954),
                          fontSize: 15,
                          fontWeight: FontWeight.bold
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = (){
                          }
                      )
                    ]
                  )
                ),
                SizedBox(height: 5,),
                Row(
                  children: [
                    Container(
                      width: 53,
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Image.asset("assets/images/Rectangle 36.png",fit: BoxFit.cover,),
                    ),
                    SizedBox(width:10,),
                    Container(
                      width: 53,
                      height: 55,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Image.asset("assets/images/Rectangle 37.png",fit: BoxFit.cover,),
                    ),
                    SizedBox(width:10,),
                    Container(
                      width: 53,
                      height: 55,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Image.asset("assets/images/Rectangle 38.png",fit: BoxFit.cover,),
                    ),
                  ],
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CustomText(
                          text: "Color",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: 0xff416954,
                        ),
                        const SizedBox(width: 20),

                        Row(
                          children: List.generate(colors.length, (index) {
                            bool isSelected = selectedColorIndex == index;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedColorIndex = index;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: isSelected
                                      ? Border.all(
                                    color: colors[index],
                                    width: 2,
                                  )
                                      : null,
                                ),
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: colors[index],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 4,vertical: 2),
                      width: 66,
                      height: 21,
                      decoration: BoxDecoration(
                        color: Color(0xffCDCBCB),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap:(){
                              countProvider.addItem();
                            },
                            child: Container(
                              width: 20,
                              height: 18,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20)
                              ),
                              child: Center(child: Icon(Icons.add,color: Color(0xff416954),size: 15,)),
                            ),
                          ),
                          CustomText(text: "$numbs", fontSize: 15, fontWeight: FontWeight.bold, color: 0xff0416954),
                          GestureDetector(
                            onTap: (){
                              countProvider.removeItem();
                            },
                            child: Container(
                              width: 20,
                              height: 18,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                              ),
                              child: Icon(Icons.remove,color: Color(0xff416954),size: 15,),
                            ),
                          )
                        ],
                      ),
                    )

                  ],

                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff2C4939),
                    padding: EdgeInsets.all(12)
                  ),
                    onPressed: (){},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(text: "Add to card", fontSize: 16, fontWeight: FontWeight.w500, color: 0xffffffff),
                        SizedBox(width: 10),
                        Container(
                          width: 2,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Color(0xff76CD9F)
                          ),
                        ),
                        SizedBox(width: 10),
                        CustomText(text: "₹${product.price}", fontSize: 16, fontWeight: FontWeight.w500, color: 0xffffffff),

                      ],
                    ))

              ],
            ),
          )

        ],
      ),
    );
  }
}
