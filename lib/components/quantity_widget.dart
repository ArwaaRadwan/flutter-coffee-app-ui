import 'package:flutter/material.dart';

class QuantityWidget extends StatefulWidget {
  const QuantityWidget({super.key});

  @override
  State<QuantityWidget> createState() => _QuantityWidgetState();
}

class _QuantityWidgetState extends State<QuantityWidget> {
  // logic
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // decrease quantity
            IconButton(
              onPressed: () {
                setState(() {
                  if (quantity > 1) quantity--;
                });
              },
             icon: Icon(Icons.remove, size: 22)),

             // quantity
            Text(
              quantity.toString(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // increase quantity
            IconButton(
              onPressed: () {
                setState(() {
                  quantity++;
                });
              }, 
            icon: Icon(Icons.add, size: 22)),
          ],
        ),
      ),
    );
  }
}
