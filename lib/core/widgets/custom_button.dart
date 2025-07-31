import 'package:flutter/material.dart';
import 'package:payment/core/utils/styles.dart';

class customButton extends StatelessWidget {
  final String text ; 
   const customButton({super.key, this.onTap , required this.text});
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: ShapeDecoration(shape:
         RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          color: const Color(0xff34AB53)  
      
       ),
       child: Center(
         child: Text(text , style: Styles.style22,),
       ),
      ),
    );
  }
}