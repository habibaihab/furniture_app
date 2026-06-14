import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BestProductsCard extends StatelessWidget {
  const BestProductsCard({super.key, required this.image, required this.title, required this.price, required this.subTitle, required this.rate});

  final String image;
  final String title;
  final double price;
  final String subTitle;
  final double rate;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 106,
                height: 90,
                decoration: BoxDecoration(
                    color: Color(0xffE3E3E3),
                    borderRadius: BorderRadius.circular(12)
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Image.asset(image,width:80,),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:40),
                      child: Container(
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
                                Text("$rate",style: TextStyle(fontSize: 12,color: Colors.orangeAccent),)
                              ],
                            ),
                          )
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                  ),),
                  Text(subTitle,style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w400
                  ),),
                  Row(
                    children: [
                      Text("₹ $price",style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                      ),),
                      SizedBox(width: 15,),
                      Container(
                        width: 37,
                        height: 37,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff416954)
                        ),
                        child: Icon(Icons.add,color: Colors.white,size: 20,),
                      )

                    ],
                  )


                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
