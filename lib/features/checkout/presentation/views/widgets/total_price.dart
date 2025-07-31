import 'package:flutter/material.dart';
import 'package:payment/core/utils/styles.dart';

class TotalPrice extends StatelessWidget {
 final  String title  ; 
 final  String value ; 
  const TotalPrice({super.key , required this.title , required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(title , style: Styles.style24,) , 
      Spacer(),
      Text(value , style: Styles.style24,)
    ],);
  }
}