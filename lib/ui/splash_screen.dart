import 'package:flutter/material.dart';
import 'package:food_app/ui/Login_screen.dart';
class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}


class _splash_screenState extends State<splash_screen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigator();
  }
  _navigator() async{
    await Future.delayed(Duration(seconds:2),(){});
    Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));

}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
      Center(
      child: Container(
      height: 200,
        width: 200,
        decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          image:const DecorationImage(
              image: AssetImage('assests/images/burger.jpg.jpg'),
              fit: BoxFit.fill
          ),
        ),
      ),
      ),
          SizedBox(height: 30,),
          TextButton(
              onPressed: (){},
              child: Container(
                width: 100,
                height: 20,
                child: Center(child: Text('Get Started',style: TextStyle(color:Color(0xffEA8D8D),),)),
                decoration: BoxDecoration(
                  color: Color(0xffFEC7B4),
                  borderRadius: BorderRadius.circular(150),

                ),
              )
          )
        ],
      ),
      
        );
    
  }
}
