import 'package:flutter/material.dart';
import 'package:payment/core/widgets/custom_button.dart';
import 'package:payment/features/checkout/presentation/views/thank_you_view.dart';

import 'package:payment/features/checkout/presentation/views/widgets/custom_credit_card.dart';
import 'package:payment/features/checkout/presentation/views/widgets/payment_methods_list_view.dart';

class PaymentDetailesViewBody extends StatefulWidget {
  const PaymentDetailesViewBody({super.key});

  @override
  State<PaymentDetailesViewBody> createState() => _PaymentDetailesViewBodyState();
}

class _PaymentDetailesViewBodyState extends State<PaymentDetailesViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
   AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return  CustomScrollView(
      slivers: [
       SliverToBoxAdapter(child: PaymentMethodsListView() ,  ) , 
       SliverToBoxAdapter(child:  CustomCreditCard(formKey: formKey,autoValidateMode: autoValidateMode,)) , 
       SliverFillRemaining(
        hasScrollBody: false,
        child: Align(
          alignment: Alignment.bottomCenter,child: Padding(
            padding: const EdgeInsets.only(bottom: 12.0 , left: 16 , right: 16),
            child:  customButton(text: "Paymen", onTap:(){
              if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
             }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ThankYouView()));
                autoValidateMode = AutovalidateMode.always;
                setState(() {});

             }}
            ))))
      ]
    );
  }
}

