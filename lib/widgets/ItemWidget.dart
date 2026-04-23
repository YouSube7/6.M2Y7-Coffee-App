import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:coffee_app/Coffee.dart';
import 'package:coffee_app/pages/ItemScreen.dart';


class ItemWidget extends StatelessWidget {
  ItemWidget({super.key , required this.coffee});
  final List coffee;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      childAspectRatio: 0.72,
      children: [
        for (int i=0 ; i < coffee.length ; i++)
          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(0xFF212325),
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  spreadRadius: 1.r,
                  blurRadius: 7.r,
                )
              ]
            ),
            child: Column(
              children: [
                InkWell(
                  onTap : (){
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ItemScreen(
                        id : coffee[i].id,
                        image : coffee[i].image,
                        name : coffee[i].name,
                        price : coffee[i].price,
                      ))
                    );
                  },
                  child: Container(
                    height: 120.h,
                    width: 120.w,
                    child: Hero(
                      tag: '${coffee[i].id}',
                      child: Image.asset(
                        coffee[i].image,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5.h,),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text(coffee[i].name , style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                    ),),
                      Text('Best Coffee', style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.white.withOpacity(0.4)
                      ),)
                    ]
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${coffee[i].price}' , style: TextStyle(
                      color: Colors.white,
                      fontSize: 17.sp,
                    ),),
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: Color(0xFFE57734),
                      ),
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
