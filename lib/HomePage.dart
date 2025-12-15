import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'CategoryChip.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 50),
                    Text(
                      "Hello Sowad",
                      style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                    ),
                    Text("Let's get something?", style: TextStyle(fontSize: 16)),

                    CarouselSlider(
                      items: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 200,
                            width: 300,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF5733),
                              borderRadius: const BorderRadius.all(Radius.circular(20)),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 10,
                                  left: 10,
                                  child: Text(
                                    "40% off during \nCovid 19",
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 10,
                                  right: 10,
                                  child: Image.asset(
                                    'assets/images/vegetable.png',
                                    height: 60,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 200,
                            width: 300,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3961F4),
                              borderRadius: const BorderRadius.all(Radius.circular(20)),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 10,
                                  left: 10,
                                  child: Text(
                                    "40% off during \nCovid 19",
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 10,
                                  right: 10,
                                  child: Image.asset(
                                    'assets/images/sports.png',
                                    height: 60,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      options: CarouselOptions(autoPlay: true, height: 150),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Top Categories",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 22,
                            ),
                          ),
                          Text(
                            "View all",
                            style: TextStyle(fontSize: 16, color: Color(0xFFFF5733)),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          CategoryChip(title: "Food"),
                          CategoryChip(title: "Electronics"),
                          CategoryChip(title: "Groceries"),
                          CategoryChip(title: "Dress"),
                          CategoryChip(title: "Toys"),
                          CategoryChip(title: "Shoes"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },

        // 🟢 Add this body part below
        body:
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: GridView.builder(
            clipBehavior: Clip. hardEdge,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,

              childAspectRatio: 1,
            ),
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 15,),
                    Image.asset("assets/images/watch.png", height: 80),
                    Text("Apple Watch",

                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    Text("Series 6 . Red",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        )),
                    Text("\$359",
                        textAlign: TextAlign.start,

                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent)),
                  ],
                ),
              );
            },
          ),

        ),

      ),
    );

  }
}
