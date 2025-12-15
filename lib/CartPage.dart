import 'package:ecommerce_ui_project/MyCartTab.dart';
import 'package:ecommerce_ui_project/MyFavouriteTab.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(length: 2, child: Scaffold(
        appBar:
        AppBar(

          centerTitle: true,
          backgroundColor: Colors.white,
          title: Text("My Adds",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black,
            ),
          ),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.shopping_bag_outlined), text: 'My Cart'),
              Tab(icon: Icon(Icons.favorite_border_outlined), text: 'My Favourite'),
            ],

          ),
          
        ),

        body: TabBarView(children: [
          MyCartTab(),
          MyFavouriteTab(),
        ]),
      )),




    );
  }
}
