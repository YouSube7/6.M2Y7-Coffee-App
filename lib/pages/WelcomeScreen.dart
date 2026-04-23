import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:coffee_app/pages/HomeScreen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Color(0xFF212325),
        child: Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/first.png'),
                fit: BoxFit.cover,
                opacity: 2.7,
              )
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 70.h, bottom: 50.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('M2Y7', style: GoogleFonts.pacifico(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 37.sp,
                    ),),
                    Text('Coffee Shop', style: GoogleFonts.pacifico(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 37.sp,
                    ),),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Feeling Low? Take a Slip of Coffee!' , style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontWeight: FontWeight.w700,
                      fontSize: 15.sp,
                    ),),
                    SizedBox(height: 30.h,),
                    Material(
                      color: Color(0xFFE57734),
                      borderRadius: BorderRadius.circular(20.r),
                      child: InkWell(
                        onTap: (){
                          Navigator.push(context,
                            MaterialPageRoute(builder: (context) => HomeScreen())
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 12.h),
                          child: Text('Get Start', style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),),
                        ),
                      ),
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
