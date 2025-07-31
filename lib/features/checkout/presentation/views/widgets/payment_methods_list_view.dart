import 'package:flutter/material.dart';
import 'package:payment/features/checkout/presentation/views/widgets/payment_details_method_items.dart';

class PaymentMethodsListView extends StatefulWidget {
  
  const PaymentMethodsListView({super.key});

  @override
  State<PaymentMethodsListView> createState() => _PaymentMethodsListViewState();
}

class _PaymentMethodsListViewState extends State<PaymentMethodsListView> {
final List<String>paymentMethodsItems  =const ["assets/svgs/cridet.svg","assets/svgs/paypal.svg"];
int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => 
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: GestureDetector(onTap: () => setState(() => activeIndex = index),child: PaymentMethodItems(isActive: index == activeIndex,image: paymentMethodsItems[index],)),
        ), itemCount: paymentMethodsItems.length,),
    );
  }
}