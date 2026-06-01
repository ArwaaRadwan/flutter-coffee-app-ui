import 'package:flutter/material.dart';

class Drink extends StatelessWidget {
  const Drink({super.key, required this.name, required this.title, required this.image, required this.price});
  final String name;
  final String title;
  final String image;
  final String price;


  @override
  Widget build(BuildContext context) {
    return //drink card
    Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3, vertical: 70),
              child: Row(),
            ),
          ),
        ),

        //drink image
        Positioned(
          top: -10,
          left: 20,
          bottom: 49,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                bottom: 0,
                child: Image.asset(
                  'assets/Ellipse 2.png',
                  width: 120,
                  fit: BoxFit.contain,
                ),
              ),
              Image.asset(
                image,
                fit: BoxFit.contain,
                width: 130,
              ),
            ],
          ),
        ),


        //drink details
        Positioned(
          top: 45,
          left: 150,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              SizedBox(height: 20),

              
              //price and button
              Row(
                children: [
                  Text(
                    price,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 100),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(115, 207, 187, 187),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(Icons.arrow_forward, color: Colors.black),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
