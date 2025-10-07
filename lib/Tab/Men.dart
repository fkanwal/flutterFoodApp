
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food_app/ui/detail_screen/menu_screen.dart';
class Men extends StatefulWidget {
  const Men({super.key});

  @override
  State<Men> createState() => _MenState();
}

class _MenState extends State<Men> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.black,
      body:Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
              child: BackButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context)=>menu_screen()));
                },
              color: Colors.white,
              ),
            ),
          const SizedBox(height: 5,),
          const Center(
            child: Text('Resturant',
              style: TextStyle(color:Colors.white,fontSize: 50,fontStyle: FontStyle.italic),),
          ),
          const SizedBox(height: 5,),
          const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Menu',
                  style: TextStyle(color:Colors.white,fontSize: 50,fontStyle: FontStyle.italic),),

                Image(image: AssetImage('assests/images/burger.jpg'),height: 100,width: 100,),
              ],
            ),
          ),
          const SizedBox(height: 20,),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Pizza',
                style: TextStyle(color:Colors.white,fontSize: 30,fontWeight: FontWeight.bold,)),
            ],
          ),
         const SizedBox(height: 10,),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Tikka boti', 
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:1450', style: TextStyle(color:Colors.white,fontSize: 10)),

            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('B.B.Q special',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:1550', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Chiken Fajita',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),

              Text('Rs:1350', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Peri Peri Pizza',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:1650', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const SizedBox(height: 10,),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Divider(thickness: 1,color: Colors.white,),
          ),
          const SizedBox(height: 10,),
          const Center(
            child: Text('Burger',
                style: TextStyle(color:Colors.white,fontSize: 30,fontWeight: FontWeight.bold,)),
          ),
          const SizedBox(height: 10,),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Monster Burger',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:550', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Zinger Burger',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:450', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('bean Burger',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),

              Text('Rs:480', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Double Decker',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:650', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const SizedBox(height: 10,),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Divider(thickness: 1,color: Colors.white,),
          ),
          const SizedBox(height: 10,),
          const Center(
            child:
                Text('Others',
                    style: TextStyle(color:Colors.white,fontSize: 30,fontWeight: FontWeight.bold,)),
          ),
          const SizedBox(height: 10,),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Flaming Pasta',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:750', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Sweet Cake',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:450', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Orange Juice',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),

              Text('Rs:400', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Soft Drinks',
                  style: TextStyle(color:Colors.white,fontSize: 10)),
              SizedBox(width: 30,),
              Text('Rs:100', style: TextStyle(color:Colors.white,fontSize: 10)),
            ],
          ),


        ],
      )
    );
  }
}
