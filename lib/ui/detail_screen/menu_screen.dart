
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food_app/Tab/tab_cart.dart';
import 'package:food_app/Tab/Men.dart';
import 'package:food_app/ui/detailScreen.dart';
import 'package:food_app/Tab/setting_screen.dart';

class  menu_screen extends StatefulWidget {
  const menu_screen({Key? key}) : super(key: key);

  @override
  State<menu_screen> createState() => _menu_screenState();
}

class _menu_screenState extends State<menu_screen> {
  final List<Map<String, dynamic>> _menuList = [
    {
      "image": 'assests/images/p8.jpg',
      "name": 'Chicken Fajita',
      "price": 'Rs.1650'
    },
    {
      "image": 'assests/images/p5.jpg',
      "name": 'Cheesiest',
      "price": 'Rs.1850'
    },
    {
      "image": 'assests/images/b2.jpg',
      "name": 'Bean Burger',
      "price": 'Rs.550'
    },
    {
      "image": 'assests/images/buu.jpg',
      "name": 'Burger',
      "price": 'Rs.350'
    },
    {
      "image": 'assests/images/pasta1.jpg',
      "name": 'Flaming Pasta',
      "price": 'Rs.779'
    },
    {
      "image": 'assests/images/pasta2.jpg',
      "name": 'Marinara',
      "price": 'Rs.850'
    },
  ];

  final List<String> _foodList = [
    'assests/images/p2.jpg',
    'assests/images/b1.jpg',
    'assests/images/d1.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
              items:[
            BottomNavigationBarItem(
          icon: GestureDetector(
              onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> menu_screen()));},
            child: Icon(
            CupertinoIcons.home,color: Colors.brown,
            ),

          ),
              label: 'Home',
              backgroundColor: Color(0xfffbc1bd),
              activeIcon: Icon(Icons.home)
            ),
                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> Men()));},
                    child: Icon(
                        Icons.restaurant_menu_rounded,color: Colors.deepPurple,size: 30,
                    ),
                  ),
                  label: 'Menu',
                  backgroundColor: Colors.deepPurple,

                ),
                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> TabCart()));},
                    child: Icon(
                        CupertinoIcons.cart_badge_plus,color: Colors.blue,
                    ),
                  ),
                  label: 'Cart',
                  backgroundColor: Colors.deepPurple,
                ),
                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> setting_screen()));},
                    child: Icon(
                        CupertinoIcons.settings,color: Colors.red,
                    ),
                  ),
                  label: 'setting',
                  backgroundColor: Colors.deepPurple,
                ),
    ]
          ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 30.0, left: 16.0, right: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               const  Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      CupertinoIcons.line_horizontal_3_decrease,
                      color: Colors.black,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      CupertinoIcons.bell_fill,
                      color: Colors.black,
                    ),
                  ],
                ),
               const  SizedBox(
                  height: 5,
                ),
               const  Text(
                  'Hey,',
                  style: TextStyle(
                    fontSize: 30,
                    fontStyle: FontStyle.italic,
                    color: Color(0xffc27d7a),
                  ),
                ),
               const  SizedBox(
                  height: 5,
                ),
               const  Text(
                  'What Would You Like To Eat?,',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xfffbc1bd),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon:const Icon(
                        Icons.search,
                        color: Colors.black,
                      ),
                      hintText: 'Food You want to eat....',
                      fillColor: Colors.grey,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                  ),
                ),
                const Text(
                  'Categories',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 5,
                ),
                const SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Container(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: _foodList.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(right: 10),
                              child: Column(
                                children: [
                                  Container(
                                    height: 90,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: AssetImage(
                                          _foodList[index],
                                        ),
                                        fit: BoxFit.fill,
                                      ),
                                    ),

                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const  SizedBox(
                  height: 20,
                ),
                const Text(
                  'Recommended',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 3 / 4, // Aspect ratio 3:4
                ),
                itemCount: _menuList.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailScreen(
                          name: _menuList[i]['name']!,
                          image: _menuList[i]['image']!,
                          price: _menuList[i]['price']!,

                        )));
                        },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0XFFFFF3C7),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.grey,
                              offset: Offset(3, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius:BorderRadius.circular(120),
                              child: Image.asset(
                                _menuList[i]["image"],height: 120,width: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 5,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                _menuList[i]["name"],
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: 1,),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 10 ),
                               child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _menuList[i]["price"],
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.pink,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        CupertinoIcons.add_circled_solid,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                             ),

                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
