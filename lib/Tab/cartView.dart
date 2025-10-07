import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:persistent_shopping_cart/persistent_shopping_cart.dart';
import 'package:food_app/Tab/Network_image.dart';



class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PersistentShoppingCart().showCartItems(
                  cartTileWidget: ({required data}) => Card(
                        child: Row(children: [
                          NetworkImageWidget(
                           imageUrl: data.productThumbnail.toString(),
                            height: 100,
                            width: 100,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.productName,
                                  style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                                Text(r"$" + data.unitPrice.toString(),
                                    style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black)),
                                IconButton(
                                    onPressed: () {
                                      PersistentShoppingCart()
                                          .removeFromCart(data.productId);
                                    },
                                    icon: Icon(Icons.delete))
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                  onPressed: () {
                                    PersistentShoppingCart()
                                        .incrementCartItemQuantity(
                                            data.productId);
                                  },
                                  icon:const  Icon(Icons.add_box)),
                              Text(data.quantity.toString()),
                              IconButton(
                                  onPressed: () {
                                    PersistentShoppingCart()
                                        .decrementCartItemQuantity(
                                            data.productId);
                                  },
                                  icon: const Icon(Icons.remove_circle)),
                            ],
                          )
                        ]),
                      ),
                  showEmptyCartMsgWidget: const Text('No Cart Item Found')),
            ),
           const  Divider(),
           const  Padding(
              padding: EdgeInsets.symmetric(vertical:8.0,horizontal:10.0),
              child: Row(
                children: [
                  Text('Delivery Charges',style: TextStyle(fontSize: 15),),
                  Spacer(),
                  Text('Free',style: TextStyle(fontSize: 20),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                const  Text('SubTotal',
                     style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black)),
                   Spacer(),
                  PersistentShoppingCart().showTotalAmountWidget(
                    cartTotalAmountWidgetBuilder:(TotalAmount)
                    {
                      return Visibility(
                          visible: TotalAmount ==0.0?false:true,
                          child: Text (TotalAmount.toString(),
                              style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black)),);
                    }
                  ),
                ],
              ),
            ),
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Container(
                    height: 40,
                    width: 200,
                    decoration: const  BoxDecoration(
                      boxShadow:  [
                        BoxShadow(
                          color: Colors.blueGrey,
                          offset: Offset(3, 3),
                        ),
                      ],
                      color: Colors.blue,
                    ),
                    child: Center(
                      child: const Text('Checkout',
                                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
                    ),
                        ),
           ),

                    ],
                  ),
                )
    );
  }
}
