import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_ui_project/AddPage.dart';
import 'package:ecommerce_ui_project/CartPage.dart';
import 'package:ecommerce_ui_project/ChatPage.dart';
import 'package:ecommerce_ui_project/HomePage.dart';
import 'package:ecommerce_ui_project/ProfilePage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'CategoryChip.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF4F5F7),
        textTheme: GoogleFonts.nunitoSansTextTheme(
          Theme.of(context).textTheme.apply(),
        ),
      ),

      home: MyHomePage(), // 👈 This line was missing
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomePage(),
    CartPage(),
    AddPage(),
    ChatPage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex, // Highlight the current tab
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,

          onTap: _onItemTapped, // Handle tap events

          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home,),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined,),
              label: 'My ads',

            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline,),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_outlined,),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_rounded,),
              label: 'Account',

            ),


      ]),
    );
  }
}
