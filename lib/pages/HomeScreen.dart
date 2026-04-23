import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:coffee_app/Coffee.dart';
import 'package:coffee_app/widgets/ItemWidget.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin{

  late TabController _tabController;
  void initState(){
    _tabController = TabController(length: 7, vsync: this , initialIndex: 6);
    _tabController.addListener(_handleTabSelection);
    super.initState();
  }
  _handleTabSelection(){
    if(_tabController.indexIsChanging){
      setState(() {});
    }
  }
  void dispose(){
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 15.h, left: 15.w , right: 15.w) ,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.sort_rounded,
                    size: 30.sp,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  Icon(
                    Icons.notifications,
                    size: 30.sp,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h,),
            Container(
              width: double.infinity,
              height: 1.h,
              color: Colors.black.withOpacity(0.5),
            ),
            SizedBox(height: 15.h,),
            Center(
              child: Text('It\' s Great Time for Coffee', style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 20.sp,
              ),)
            ),
            SizedBox(height: 15.h,),
            Container(
              width: double.infinity,
              height: 50.h,
              padding: EdgeInsets.only(left: 10.w, top: 3.h),
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 50, 54, 56),
                borderRadius: BorderRadius.circular(17.r),
              ),
              child: Center(
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20.sp,
                      color: Colors.white.withOpacity(0.4),
                    ),
                    hintText: 'Search Coffee',
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 15.sp,
                    ),
                
                  ),
                ),
              ),
            ),
            SizedBox(height: 15.h,),
            TabBar(
              indicatorPadding: EdgeInsets.zero,
              controller: _tabController,
              labelColor: Color(0xFFE57734),
              isScrollable: true,
              labelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 17.sp,
              ),
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(
                  width: 3.w,
                  color: Color(0xFFE57734),
                )
              ),
              labelPadding: EdgeInsets.symmetric(horizontal: 15.w),
              tabs: [
                Tab(text: 'Americano',),
                Tab(text: 'Capucino',),
                Tab(text: 'Ekspress Coffee',),
                Tab(text: 'Lattle',),
                Tab(text: 'Makiato',),
                Tab(text: 'Mokko',),
                Tab(text: 'All views of Coffee',),
              ],
            ),
            SizedBox(height: 15.h,),
            Center(
              child: [
                ItemWidget(coffee : coffee1),
                ItemWidget(coffee : coffee2),
                ItemWidget(coffee : coffee3),
                ItemWidget(coffee : coffee4),
                ItemWidget(coffee : coffee5),
                ItemWidget(coffee : coffee6),
                ItemWidget(coffee : coffee7),
              ][_tabController.index],
            ),
          ],
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Color.fromARGB(255, 50, 54, 56),
        color: Color(0xFF212325),
        items: [
          Icon(
            Icons.home,
            color: Colors.white,
            size: 30.sp,
          ),
          Icon(
            Icons.favorite_border,
            color: Colors.white,
            size: 30.sp,
          ),
          Icon(
            Icons.notifications,
            color: Colors.white,
            size: 30.sp,
          ),
          Icon(
            Icons.person,
            color: Colors.white,
            size: 30.sp,
          ),
        ],
      ),
    );
  }
}
