import 'package:flutter/material.dart';

class MyFavouriteTab extends StatefulWidget {
  const MyFavouriteTab({super.key});

  @override
  State<MyFavouriteTab> createState() => _MyFavouriteTabState();
}

class _MyFavouriteTabState extends State<MyFavouriteTab> {
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        body:
        ListView(
          padding: EdgeInsets.all(10.0),
          children: <Widget>[
            SizedBox(
              height: 80,
              child: Card(
                color: Colors.white,
                elevation: 8,

                child:

                Row(

                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset("assets/images/watch.png", height: 60 ,width: 60,),
                    ),
                    Column(
                      children: [
                        Padding(

                          padding: const EdgeInsets.only(left: 4, right: 8, top: 14),
                          child: Text("Apple Watch", style:
                            TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 18,
                            ),),
                        ),
                        Padding(
                          padding: const EdgeInsets.only( right: 24, top: 0),
                          child: Text("Series 6 . Red",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              )),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 100, right: 8, top: 3
                      ),
                      child: Text("\$ 359",
                          textAlign: TextAlign.start,

                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurpleAccent)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 80,
              child: Card(
                color: Colors.white,
                elevation: 8,

                child:

                Row(

                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset("assets/images/watch.png", height: 60 ,width: 60,),
                    ),
                    Column(
                      children: [
                        Padding(

                          padding: const EdgeInsets.only(left: 4, right: 8, top: 14),
                          child: Text("Apple Watch", style:
                            TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 18,
                            ),),
                        ),
                        Padding(
                          padding: const EdgeInsets.only( right: 24, top: 0),
                          child: Text("Series 6 . Red",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              )),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 100, right: 8, top: 3
                      ),
                      child: Text("\$ 359",
                          textAlign: TextAlign.start,

                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurpleAccent)),
                    ),
                  ],
                ),
              ),
            ),

          ],

        ),
      );
  }
}