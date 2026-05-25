import 'package:app_cuoi_ky/view/add_product.dart';
import 'package:app_cuoi_ky/view/delete_product.dart';
import 'package:app_cuoi_ky/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  List<Widget> listBody = [];
  PageController pageViewController = PageController();

  @override
  void initState() {
    super.initState();
    listBody = [
      ProductListScreen(),
      AddProductScreen(),
      DeleteProductScreen(),
      // UpdateProductScreen(productId: 1,),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    pageViewController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "App Bán Đồ ăn",
          style: TextStyle(
            fontSize: 25,
            color: Colors.blue,
          ),
        ),
        centerTitle: true,
      ),
      body: PageView(
        children: listBody,
        controller: pageViewController,
        onPageChanged: _onItemTapped,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black.withOpacity(0.1),
          )
        ]),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
            child: GNav(
              rippleColor: Colors.grey[300]!,
              hoverColor: Colors.grey[100]!,
              gap: 8,
              activeColor: Colors.white,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(microseconds: 400),
              tabBackgroundColor: const Color.fromARGB(255, 50, 71, 255),
              color: Colors.black,
              tabs: const [
                GButton(
                  icon: LineIcons.home,
                  text: 'Trang chủ',
                ),
                GButton(
                  icon: LineIcons.plus,
                  text: 'Thêm',
                ),
                GButton(
                  icon: LineIcons.minus,
                  text: 'Xóa',
                ),
              ],
              selectedIndex: _selectedIndex,
              // onTabChange: (index) {
              //   setState(() {
              //     _selectedIndex = index;
              //   });
              // },
              onTabChange: _onItemTapped,
            ),
          ),
        ),
      ),
    );
  }
}