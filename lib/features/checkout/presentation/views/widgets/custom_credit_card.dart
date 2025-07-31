import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class CustomCreditCard extends StatefulWidget {
 final GlobalKey<FormState> formKey;
final AutovalidateMode autoValidateMode;
  const CustomCreditCard({super.key  , required this.formKey , required this.autoValidateMode});

  @override
  State<CustomCreditCard> createState() => _CustomCreditCardState();
}

class _CustomCreditCardState extends State<CustomCreditCard> {
 
  
    String cardNumber ="" , cardHolderName ="" , cvvCode  = "", expiryDate = "" ; 
   bool showBackView = false;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
    CreditCardWidget(
      cardNumber: cardNumber,
       cardHolderName: cardHolderName,
        cvvCode: cvvCode,
         showBackView: showBackView,
          expiryDate: expiryDate,
           onCreditCardWidgetChange: (CreditCardBrand ) {  },
           isHolderNameVisible: true,
           
           ),
      
      CreditCardForm(
        cardNumber: cardNumber,
         expiryDate: expiryDate,
          cardHolderName: cardHolderName,
           cvvCode: cvvCode,
           autovalidateMode:widget.autoValidateMode, 
            onCreditCardModelChange: (CreditCardModel) {
    cardNumber = CreditCardModel.cardNumber;
    cardHolderName = CreditCardModel.cardHolderName;
    cvvCode = CreditCardModel.cvvCode;
    expiryDate = CreditCardModel.expiryDate;
    showBackView = CreditCardModel.isCvvFocused;
    
    setState(() {
      
    });
      }, formKey: widget.formKey)
    
    ],); 
  }
}