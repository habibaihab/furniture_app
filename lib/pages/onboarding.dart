import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset("assets/images/unsplash_FkKClUPUURU.png"),
          Gap(25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text("Enjoy Your Online\nShopping.",style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              color: Color(0xff243B31)
            ),),
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text("Browser through all categories and shop the best furniture for your dream house",style: GoogleFonts.inter(
                fontSize: 14,
            ),),
          ),
          Gap(20),
          Center(
            child: SizedBox(
              width: 370,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Color(0xff2C4939),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(30)
                  )
                ),
                  onPressed: (){
                  Navigator.pushReplacementNamed(context, "layout");
                  }, child: Text("Get Start",style: GoogleFonts.inter(
                fontSize: 16,
              ),)),
            ),
          )
        ],
      ),
    );
  }
}
