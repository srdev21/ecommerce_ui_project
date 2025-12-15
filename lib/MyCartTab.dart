import 'package:flutter/material.dart';

class MyCartTab extends StatefulWidget {
  const MyCartTab({super.key});

  @override
  State<MyCartTab> createState() => _MyCartTabState();
}

class _MyCartTabState extends State<MyCartTab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          clipBehavior: Clip. hardEdge,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,

            childAspectRatio: 1,
          ),
          itemCount: 2,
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

    );
  }
}
