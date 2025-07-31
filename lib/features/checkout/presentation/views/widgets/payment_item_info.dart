import 'package:flutter/material.dart';
import 'package:payment/core/utils/styles.dart';

class PaymentItemInfo extends StatelessWidget {
 final String title , value ;
  const PaymentItemInfo({super.key , required this.title , required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(title , style: Styles.style18,textAlign: TextAlign.center,) , 
      Spacer(),
      Text(value , style: Styles.styleBold18,textAlign:TextAlign.center ,)
    ],);
  }
}