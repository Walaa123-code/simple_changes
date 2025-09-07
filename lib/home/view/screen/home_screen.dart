import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //double border = Random().nextDouble();
  String x = 'Buttom';
  double border = 30;
  double height = 100;
  double weight = 100;
  Color color = Colors.teal;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          x,
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: color,
        toolbarHeight: 100,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 40,
            ),
            Container(
              height: height,
              width: weight,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(100),

                // border: Border.all(color: Colors.black, width: border)
              ),
              child: Center(
                child: Text(
                  x,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(
              height: 60,
            ),
            Card(
              child: IconButton(
                  onPressed: () {
                    border = 50;
                    x = 'Home';
                    color = Colors.purpleAccent;
                    height = 100;
                    weight = 120;
                    setState(() {});
                  },
                  icon: Icon(
                    Icons.home,
                    size: 50,
                    color: Colors.purpleAccent,
                  )),
            ),
            SizedBox(
              height: 20,
            ),
            Card(
              child: IconButton(
                  onPressed: () {
                    border = 10;
                    height = 100;
                    weight = 150;
                    x = 'Search';
                    color = Colors.brown;
                    setState(() {});
                  },
                  icon: Icon(Icons.search, size: 50, color: Colors.brown)),
            ),
            SizedBox(
              height: 20,
            ),
            Card(
              child: IconButton(
                  onPressed: () {
                    border = 30;
                    height = 140;
                    weight = 160;
                    x = 'Home';
                    color = Colors.purpleAccent;
                    setState(() {});
                    border = 60;
                    x = 'Facebook';
                    color = Colors.blue;
                    setState(() {});
                  },
                  icon: Icon(Icons.facebook, size: 50, color: Colors.blue)),
            )
          ],
        ),
      ),
    );
  }
}
