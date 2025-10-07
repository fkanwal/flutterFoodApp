import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food_app/Tab/Network_image.dart';
import 'package:food_app/Tab/cartView.dart';
import 'package:food_app/ui/item_model.dart';
import 'package:persistent_shopping_cart/model/cart_model.dart';
import 'package:persistent_shopping_cart/persistent_shopping_cart.dart';

class TabCart extends StatefulWidget {
 const  TabCart({super.key});

  @override
  State<TabCart> createState() => _TabCartState();
}

class _TabCartState extends State<TabCart> {
  PersistentShoppingCart cart= PersistentShoppingCart();
  List<ItemModel> itemList = const [
    ItemModel(productId: '1', productImage: 'https://cdn.pixabay.com/photo/2017/08/04/11/35/burger-2579902_1280.jpg', productName: 'Burger', productPrice: 350),
    ItemModel(productId: '2', productImage: 'https://lh3.googleusercontent.com/8u4a44WXxY9N3nI-j74stIBhUwTWxcCdfilr0YK9WRpq1mlBjrx-SElSTcrIOzvDtFyNce5rEJJn4TRdHY8A9Pho5Z7KMdHXTX15hXM=w300-rw', productName: 'Burger', productPrice: 440),
    ItemModel(productId: '3', productImage: 'https://cdn.pixabay.com/photo/2016/10/31/18/14/dessert-1786311_640.jpg', productName: 'Desert', productPrice: 550),
    ItemModel(productId: '4', productImage: 'https://img.pikbest.com/origin/10/14/03/204pIkbEsT3Yj.jpg!w700wp', productName: 'Pizza', productPrice: 1350),
    ItemModel(productId: '5', productImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSJMqBKXuvaWJDRNMpD51vA0G4Zw0h_GJZCxg&s', productName: 'Pizza', productPrice: 1500),
    ItemModel(productId: '6', productImage: 'https://b.zmtcdn.com/data/pictures/chains/8/113158/dbffa477f6ea87fec76c8b3f5578d274.jpg?fit=around|960:500&crop=960:500;*,*', productName: 'Appitizer', productPrice: 850),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List '),
        centerTitle: true,
        actions: [
          PersistentShoppingCart().showCartItemCountWidget(
              cartItemCountWidgetBuilder: (itemCount)=> IconButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>CartView()));
                  },
                  icon:  Badge(
                 label:  Text(itemCount.toString(),
                  ),
                    child:const Icon(Icons.shopping_cart_outlined),
                  )
              )
          )
        ],
      ),
      body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: ListView.builder(
            itemCount: itemList.length,
              itemBuilder: (context , index){
              final item=itemList[index];
              return Card(
                child: Column(
                  children: [
                    Row(
                      children: [
                     NetworkImageWidget(
                       imageUrl:item.productImage ,
                       height: 100,
                       width: 100,
                     ),
                        const SizedBox(width: 10,),
                           Expanded(
                             child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.productName,
                                      style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black) ,),
                                    Text(r"$"+item.productPrice.toString(),
                                      style:const TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black)
                                    ),
                                    PersistentShoppingCart().showAndUpdateCartItemWidget(
                                        inCartWidget: const  Text('Removed'),
                                        notInCartWidget: const Text('Add To Cart'),
                                        product: PersistentShoppingCartItem(
                                            productId: item.productId,
                                            productName: item.productName,
                                            unitPrice: double.parse(item.productPrice.toString()),
                                            quantity: 1,
                                          productThumbnail: item.productImage,
                                        ),
                                    )
                                  ],
                                ),
                           ),


                      ],
                    )
                  ],
                ),
              );

              }),
        ),
      )
    );
  }
}
//https://cdn.pixabay.com/photo/2016/10/31/18/14/dessert-1786311_640.jpg
//https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSCHYJt-icJWv8vLkEX7hy7Z3ZW9k4Tb7-XhZuo5dL7vSEaEB7DKK8w6y-h5w0xdLj9CHY&usqp=CAU