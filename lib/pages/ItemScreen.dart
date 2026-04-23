import 'package:coffee_app/Coffee.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_icons/cupertino_icons.dart';


class ItemScreen extends StatefulWidget {
  ItemScreen({super.key , required this.id , required this.image, required this.price , required this.name});
  final int id , price;
  final String image , name;

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  @override

  int _counter = 0;
  int _price = 0;

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 15.h),
                child: InkWell(
                  onTap: (){
                    Navigator.of(context).pop();
                  },
                  child: Icon(
                    Icons.arrow_back,
                    size: 25.sp,
                    color: Colors.white.withOpacity(0.4),
                  ),
                ),
              ),
              SizedBox(height: 15.h,),
              Center(
                child: Hero(
                  tag: '${widget.id}',
                  child: Image.asset(
                    widget.image,
                  ),
                ),
              ),
              SizedBox(height: 70.h,),
              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: Text('Best Coffee', style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 20.sp,
                ),),
              ),
              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: Text(widget.name , style: TextStyle(
                  color: Colors.white,
                  fontSize: 25.sp,
                  fontWeight: FontWeight.bold,
                ),),
              ),
              SizedBox(height: 20.h,),
              Padding(
                padding: EdgeInsets.only(left: 20.w, right: 40.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 40.h,
                      width: 120.w,
                      decoration: BoxDecoration(
                        color: Color(0xFF212325),
                        borderRadius: BorderRadius.circular(15.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            spreadRadius: 1.r,
                            blurRadius: 7.r,
                          )
                        ]
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: (){
                              setState(() {
                                _counter ++;
                                _price = _price + widget.price;
                              });
                            },
                            child: Icon(
                              CupertinoIcons.plus,
                              color: Colors.white.withOpacity(0.4),
                              size: 22.sp,
                            ),
                          ),
                          Text(_counter.toString(), style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17.sp,
                          ),),
                          InkWell(
                            onTap: (){
                              setState(() {
                                if(_counter > 1) {
                                  _counter --;
                                  _price = _price - widget.price;
                                }
                              });
                            },
                            child: Icon(
                              CupertinoIcons.minus,
                              color: Colors.white.withOpacity(0.4),
                              size: 22.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text('\$${_price}' , style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),)
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text(
                  'Coffee is a major source of antioxidants in the diet. it has many health benefits. Let\'s Do It Together!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    height: 0.90,
                    color: Colors.white.withOpacity(0.4),
                    fontSize: 17.sp,
                  ),
                ),
              ),
              SizedBox(height: 15.h,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 10.h),
                      decoration: BoxDecoration(
                        color: Color(0xFF212325),
                        borderRadius: BorderRadius.circular(15.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            spreadRadius: 1.r,
                            blurRadius: 7.r,
                          )
                        ]
                      ),
                      child: Text('Add to Cart' , style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: Color(0xFFE57734),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                        size: 27.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
