import 'package:flutter/material.dart';
import 'package:furniture_app/widgets/custom_Text.dart';
import 'package:google_fonts/google_fonts.dart';

class Profile extends StatelessWidget {
   Profile({super.key});

  final _green = Color(0xff2E5D45);

   String getInitials(String? name){
     if(name != null && name.trim().isNotEmpty){
       List<String> parts = name.trim().split(" ");
       String first = parts[0][0];
       if(parts.length>1){
         String second = parts[1][0];
         return (first + second).toUpperCase();
       }
       return first.toUpperCase();

     }
     return "?";
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black26,
        elevation:4 ,
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        title: CustomText(text: "My Profile", fontSize: 25, fontWeight: FontWeight.bold, color:0xff2E5D45),
        actions: [
          Icon(Icons.settings,size: 25,color: _green,)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      offset: Offset(0, 5),
                      blurRadius: 5
                    )
                  ]
                ),
                child: Row(
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _green
                      ),
                      child: Text(getInitials("Habiba Ihab"),style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 24
                      ),),
                    ),
                    SizedBox(width: 20,),
                    Expanded(
                      child: Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(text: "Habiba Ihab", fontSize: 18, fontWeight: FontWeight.bold, color: 0xff000000),
                          CustomText(text: "habibaihab73@gmail.com", fontSize: 12, fontWeight: FontWeight.normal, color: 0xff304E3E),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 5),
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            decoration: BoxDecoration(
                              color: Color(0xffEAF3EE),
                              borderRadius: BorderRadius.circular(20)
                            ),
                            child: Text("Gold member"),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                offset: Offset(0, 5),
                                blurRadius: 5
                            )
                          ]
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.shopping_bag_outlined,size: 25,color: Colors.grey,),
                          SizedBox(height: 25,),
                          Text("7",style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.bold
                          ),),
                          Text("Orders",style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.grey,
                          ),)
        
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15,),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                offset: Offset(0, 5),
                                blurRadius: 5
                            )
                          ]
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.favorite_outline_outlined
                            ,size: 25,color: Colors.grey,),
                          SizedBox(height: 25,),
                          Text("11",style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                          ),),
                          Text("Wishlist",style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.grey,
                          ),)
        
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Text("Account",style: TextStyle(
                fontSize: 18,
                color: Colors.grey
              ),),
        
              Container(
                padding: EdgeInsets.all(15),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          offset: Offset(0, 5),
                          blurRadius: 5
                      )
                    ]
                ),
                child: Column(
                  spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Color(0xffDCD8D4),
                                borderRadius: BorderRadius.circular(12)
                              ),
                              child: Icon(Icons.person,color: Colors.black,),
                            ),
                            SizedBox(width: 20,),
                            Text("Edit Profile",style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),)
                          ],
                        ),
                        Icon(Icons.arrow_forward_ios_rounded,size: 15,color: Colors.grey,)
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      height: 2,
                      color: Colors.grey[200],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Color(0xffDCD8D4),
                                  borderRadius: BorderRadius.circular(12)
                              ),
                              child: Icon(Icons.location_on_sharp,color: Colors.black,),
                            ),
                            SizedBox(width: 20,),
                            Text("My addresses",style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),)
                          ],
                        ),
                        Icon(Icons.arrow_forward_ios_rounded,size: 15,color: Colors.grey,)
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      height: 2,
                      color: Colors.grey[200],
                    ),
                    Row(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Color(0xffDCD8D4),
                                  borderRadius: BorderRadius.circular(12)
                              ),
                              child: Icon(Icons.notifications,color: Colors.black,),
                            ),
                            SizedBox(width: 20,),
                            Text("Notifications",style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),)
                          ],
                        ),
                        Icon(Icons.arrow_forward_ios_rounded,size: 15,color: Colors.grey,)
                      ],
                    ),
        
                  ],
                ),
              ),
              Row(
                // crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                            color: Color(0xffF44545).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Icon(Icons.logout,color: Colors.red,),
                      ),
                      SizedBox(width: 20,),
                      Text("Log Out",style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),)
                    ],
                  ),
                ],
              ),
        
        
            ],
          ),
        ),
      ),
    );
  }
}
