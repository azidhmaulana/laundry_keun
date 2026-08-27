import 'package:flutter/material.dart';
import 'package:laundry_keun/navPages/home_page.dart';
import 'package:laundry_keun/navPages/keranjang_page.dart';
import 'package:laundry_keun/navPages/notif_page.dart';
import 'package:laundry_keun/navPages/wish_list_page.dart';
import 'package:laundry_keun/dummyData/laundry_place.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List pages = [
    const HomePage(),
    const WishPage(),
    const KeranjangPage(),
    const NotificationPage(),
  ];

  int currentIndex = 0;
  void onTap(int index){
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black38,
                spreadRadius: 0,
                blurRadius: 10
            ),
          ]
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30.0),
            topRight: Radius.circular(30.0),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            onTap: onTap,
            currentIndex: currentIndex,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favorite"),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),label: "Shopping Bag"),
              BottomNavigationBarItem(icon: Icon(Icons.notifications),label: "Notification"),
            ],
          ),
        ),
      ),
    );
  }
}