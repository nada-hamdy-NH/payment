import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:payment/core/utils/styles.dart';
import 'package:payment/features/checkout/presentation/views/widgets/CardInfoWidget.dart';
import 'package:payment/features/checkout/presentation/views/widgets/payment_item_info.dart';
import 'package:payment/features/checkout/presentation/views/widgets/total_price.dart';

class ThankYouCard extends StatelessWidget {
  const ThankYouCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: const Color(0xffEDEDED),  
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 50 + 16 , left: 22 , right: 22),
        child: Column(children: [
          const Text("Thank You!" ,textAlign: TextAlign.center,  style: Styles.style25,) ,
          Text("Your transaction was successful",textAlign: TextAlign.center,  style: Styles.style20,) , 
          const SizedBox(height: 42,),
          const PaymentItemInfo(title: "Date" , value: r'01/24/2023') ,
          const SizedBox(height: 20) , 
           const PaymentItemInfo(title: "Time" , value: r'10:15 AM') ,
             const SizedBox(height: 20) , 
           const PaymentItemInfo(title: "To" , value: r'Sam Louis') ,
           const Divider(thickness: 2,height: 60,)  , 
           const TotalPrice(title: "Total", value: r'$50',) , 
           const SizedBox(height: 30),

           const CardInfoWidget() , 
           const Spacer(),
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Icon(FontAwesomeIcons.barcode , color: Colors.black,size: 64,) ,
           
            Container(
              height: 58,
              width: 113,
              decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15) , 
              side: BorderSide(width: 1.5 , color: Color(0xff34AB53))
              ),
              
              ),
              child: Center(child: Text("PAID" , style: Styles.style18.copyWith(color: Color(0xff34AB53) ,) ,)),
            )
           ],) , 
           SizedBox(
            height: ((MediaQuery.of(context).size.height * .2 + 20)/2)-29,
           )

           
        ],),
      ),
    );
  }
}

