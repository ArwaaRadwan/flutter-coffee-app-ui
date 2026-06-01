import 'package:coffee_app/components/quantity_widget.dart';
import 'package:coffee_app/components/toggle_widget.dart';
import 'package:coffee_app/model/model.dart';
import 'package:flutter/material.dart';

class DrinkDetails extends StatefulWidget {
  const DrinkDetails({super.key});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  // Animation
  final PageController _controller = PageController(viewportFraction: 0.5);
  double _currentPage = 0;
  List<IconData> icons = [Icons.coffee, Icons.coffee, Icons.coffee];
  List<double> iconSizes = [21, 26, 30];
  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page ?? 1;
      });
    });
  }

  // logic
  int selectedIndex = 0;

  // access model easily
  final drinks = DrinkModel.drinks;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          //widget 1
          Positioned(
            top: 70,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //drink details
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      textAlign: TextAlign.start,
                      drinks[_currentPage.round()].title,
                      style: TextStyle(),
                    ),
                  ],
                ),

                //price
                Text(
                  drinks[_currentPage.round()].price,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          //widget 2
          PageView.builder(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final scale = 1 - (_currentPage - index).abs() * 0.1;
              final translateY = 450 * (_currentPage - index).abs();

              return Transform.translate(
                offset: Offset(translateY, 0),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1.0),

                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          //Shadow
                          Positioned(
                            bottom: 90,
                            child: Container(
                              width: 180,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black87,
                                    blurRadius: 80,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          //Drink image
                          Image.asset(
                            drinks[index].image,
                            fit: BoxFit.contain,
                            height: 650,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Multi selection
          Positioned(
            bottom: 46,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),

              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(3, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            width: 55,
                            height: 55,
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.black26,
                                width: 1.5,
                              ),
                              color: selectedIndex == index
                                  ? Colors.brown[200]
                                  : Colors.white,
                            ),
                            // icon
                            child: Icon(
                              icons[index],
                              size: iconSizes[index],
                              color: selectedIndex == index
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        );
                      }),
                    ),

                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //switcher
                        ToggleWidget(),
                        SizedBox(width: 10),
                        Expanded(child: QuantityWidget()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
