import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PaymentMethodItems extends StatelessWidget {
  final bool isActive;
  final String image;
  const PaymentMethodItems({super.key ,  this.isActive = false , required this.image});

  @override
  Widget build(BuildContext context) {
    return  AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        height: 62,
        width: 103,
        decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          width: 1.5 , 
           color: isActive ?  Color(0xff34AB53) : Colors.grey
        )
        ), 
        shadows: [
          BoxShadow(
           color:isActive ?  Color(0xff34AB53) : Color(0xffffffff) , 
        blurRadius: 4,
          offset: Offset(0, 0),
          spreadRadius: 0
        )],),
        
        child:Container(
          decoration:  BoxDecoration(borderRadius: BorderRadius.circular(15),color:Colors.white ,),
          child: Center(child: SvgPicture.asset(image , fit: BoxFit.scaleDown, )),)
         );
  }
}