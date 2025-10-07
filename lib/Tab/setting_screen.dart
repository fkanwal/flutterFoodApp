
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_app/Tab/tab_cart.dart';

import '../ui/detail_screen/menu_screen.dart';
import 'Men.dart';

class setting_screen extends StatefulWidget {
  const setting_screen({super.key});

  @override
  State<setting_screen> createState() => _setting_screenState();
}

class _setting_screenState extends State<setting_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue[100],
        title:const Text('Setting'),
        actions: [
          IconButton(onPressed: (){},
              icon: const Icon(Icons.settings) )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          items:[
            BottomNavigationBarItem(
                icon: GestureDetector(
                  onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>const  menu_screen()));},
                  child: const Icon(
                    CupertinoIcons.home,color: Colors.brown,
                  ),

                ),
                label: 'Home',
                backgroundColor:const Color(0xfffbc1bd),
                activeIcon: const Icon(Icons.home)
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> Men()));},
                child:const  Icon(
                  Icons.restaurant_menu_rounded,color: Colors.deepPurple,size: 30,
                ),
              ),
              label: 'Menu',
              backgroundColor: Colors.deepPurple,

            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> TabCart()));},
                child: const  Icon(
                  CupertinoIcons.cart_badge_plus,color: Colors.blue,
                ),
              ),
              label: 'Cart',
              backgroundColor: Colors.deepPurple,
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> setting_screen()));},
                child: const  Icon(
                  CupertinoIcons.settings,color: Colors.red,
                ),
              ),
              label: 'setting',
              backgroundColor: Colors.deepPurple,
            ),
          ]
      ),
      body: Center(
        child: Container(
            height: 300,
            width: 400,
            decoration: const BoxDecoration(color: Colors.white, boxShadow: [
              BoxShadow(color: Colors.grey, offset: Offset(3, 3))
            ]),
            child: ListView(
              children: const [
                ListTile(
                  leading: Icon(CupertinoIcons.profile_circled),
                  title: Text('profile'),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                SizedBox(height: 20,),
                ListTile(
                  leading: Icon(CupertinoIcons.home),
                  title: Text('Home'),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                SizedBox(height: 20,),
                ListTile(
                  leading: Icon(CupertinoIcons.heart_circle_fill),
                  title: Text('Favorite'),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                SizedBox(height: 20,),
                ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Log Out'),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
              ],
            )),
      ),
    );
  }
}
