import 'package:flutter/material.dart';
import 'package:payment/core/widgets/custom_button.dart';
import 'package:payment/features/checkout/presentation/views/payment_details_view.dart';
import 'package:payment/features/checkout/presentation/views/widgets/cart_info_item.dart';
import 'package:payment/features/checkout/presentation/views/widgets/custom_app_bar.dart';
import 'package:payment/features/checkout/presentation/views/widgets/payment_methods_list_view.dart';
import 'package:payment/features/checkout/presentation/views/widgets/total_price.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(title: "My Cart"),
      body:  Padding(
        padding:  const EdgeInsets.symmetric(horizontal: 20 , vertical: 5),
        child: Column(
          children: [
           const SizedBox(height: 18),
            const Expanded(child: Image(image: AssetImage('assets/images/basket.png') , height: 424 , width: 277)) , 
             const SizedBox(height: 25),

            const OrderInfoItem(title: 'Order Subtotal' , value: r'$42.97') , 
             const SizedBox(height: 3),
             const OrderInfoItem(title: 'Discount' , value: r'$0') , 
             const SizedBox(height: 3),
             const OrderInfoItem(title: 'Shipping' , value: r'$8') , 
             
             const Divider(
               thickness: 2,
               height: 34,
               color: Color(0xffc7c7c7)
             )
             , 
             const TotalPrice(title:"Total" , value: r'$50' ,) , 
             const SizedBox(height: 16),
            customButton(text: "Compelete Payment", onTap: (){
             showModalBottomSheet(context: context,
             shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
              builder: (context) { return const PaymentMethodsBottomSheet();});
            },), 
             const SizedBox(height: 12),

          ],
        ),
      ),
    );
  }

 
}

class PaymentMethodsBottomSheet extends StatelessWidget {
  const PaymentMethodsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
           SizedBox(height: 16,),
        PaymentMethodsListView(),
        SizedBox(height: 32,),
        customButton(text: "Contenue", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentDetailsView())),)
      ],),
    );
  }
}

 
 