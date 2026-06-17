import 'package:flutter/material.dart';
import 'package:furniture_app/models/product_model.dart';
import 'package:furniture_app/widgets/best_products_card.dart';
import 'package:furniture_app/widgets/custom_Text.dart';
import 'package:furniture_app/widgets/product_card.dart';
import 'package:furniture_app/widgets/search.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List categories = [
    "Chairs",
    "Cupboard",
    "Tables",
    "Lamps",
    "Beds"
  ];
  int selectedCategory = 0;

  List<ProductModel> filteredProducts = products;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black26,
        elevation:4 ,
        title: CustomText(
          text: "Discover The Best\nFurniture.",
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: 0xff416954,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 32),
            child: CircleAvatar(
              backgroundImage: AssetImage(
                "assets/images/c7699c438402da3eb0e2784061394b81c17241b9.png",
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              Search(
                onSearch: (value) {
                  setState(() {
                    filteredProducts = products
                        .where((item) =>
                        item.title.toLowerCase().contains(value.toLowerCase()))
                        .toList();
                  });
                },
              ),
              SizedBox(height: 20,),
              CustomText(text: "Categories", fontSize: 20, fontWeight: FontWeight.bold, color: 0xff416954),
              SizedBox(height: 20,),
              SizedBox(
                height: 35,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedCategory == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 400),
                          height: 35,
                          width: 100,
                          decoration: BoxDecoration(
                            color: isSelected ? Color(0xff416954) :  Color(0xffF2F2F2),
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Center(child: Text(categories[index],style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white :  Color(0xff416954)
                          ),)),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => Gap(20),
                    itemCount: categories.length),
              ),
              SizedBox(height: 20,),
              SizedBox(
                height: 340,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ProductCard(product: filteredProducts[index],);
                    },
                    separatorBuilder: (context,index)=>SizedBox(width: 10,),
                    itemCount: filteredProducts.length),
              ),
              SizedBox(height: 15,),
              CustomText(text: "Best Seller", fontSize: 20, fontWeight: FontWeight.bold, color: 0xff416954),
              SizedBox(height: 15,),
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                    itemBuilder:  (context, index) {
                      return BestProductsCard(image: bestProducts[index].image, title:  bestProducts[index].title, price: bestProducts[index].price, subTitle:  bestProducts[index].category, rate: bestProducts[index].rating);
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 10,),
                    itemCount: bestProducts.length),
              )
            ],
          ),
        ),
      ),
    );
  }
}
