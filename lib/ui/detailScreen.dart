import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';





class DetailScreen extends StatefulWidget {

  final String name;
  final String image;
  final String price;

  const DetailScreen({super.key, required this.name, required this.image, required this.price, });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
    void _decrementCounter() {
      setState(() {
        _counter--;
      });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      body: Center(
        child: ListView(
          children: [
                 Container(
                    width: double.infinity,
                    child: Image.asset(widget.image)),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 1,),
           const  Padding(
              padding:  EdgeInsets.symmetric(vertical: 2,horizontal: 15),
              child:  Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.star_outlined,color:Colors.yellow,size: 15,),
                  Icon(Icons.star_outlined,color:Colors.yellow,size: 15,),
                  Icon(Icons.star_outlined,color:Colors.yellow,size: 15,),
                  Icon(Icons.star_outline,size: 15,),
                  Icon(Icons.star_outline,size: 15,),
                  SizedBox(width: 10,),
                  Text('3.5 Star Rating',style: TextStyle(color: Colors.black38,fontSize: 10),)
                ], ),
            ),
            Row(children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  widget.price,
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: _decrementCounter,
                    child: Icon(Icons.minimize)),
              ),
              SizedBox(width: 5,),
              Text('$_counter',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              SizedBox(width: 5,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed:
                   _incrementCounter,

                    child: Icon(Icons.add)),
              ),

                ],
              ),
            const SizedBox(height: 10),
             const Padding(
               padding:  EdgeInsets.all(8.0),
               child: Text('Description',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
             ),
            const  Padding(
               padding:  EdgeInsets.all(8.0),
               child: Text('Fast food refers to quick-service meals typically prepared and served rapidly '
                    'in restaurants, food chains, or stands. These meals often include items such as '
                    'hamburgers, fried chicken, pizzas, and sandwiches, accompanied by '
                    'sides like fries and sodas. ',style: TextStyle(fontSize: 10,),),
             ),
            const SizedBox(height: 120,),
            GestureDetector(
              onTap: (){
              },
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  boxShadow: const [
                  BoxShadow(
                    color: Colors.blueGrey,
                    offset: Offset(3, 3),
                  ),
                  ],
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.blue,
                ),
                  child: const  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                          child: Text('Add to cart',
                              style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
                        ),
                      SizedBox(width: 15,),
                      Icon(CupertinoIcons.cart_badge_plus),
                    ],
                  ),
                  )

              ),

          ],
        ),
      ),
    );
  }
}
