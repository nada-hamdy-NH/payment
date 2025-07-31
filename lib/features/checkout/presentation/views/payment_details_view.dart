import 'package:flutter/material.dart';
import 'package:payment/features/checkout/presentation/views/widgets/custom_app_bar.dart';
import 'package:payment/features/checkout/presentation/views/widgets/payment_detailes_view_body.dart';

class PaymentDetailsView extends StatelessWidget {
  const PaymentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       backgroundColor: Colors.white,
      appBar:buildAppBar(title: "Payment Details") ,
      body:PaymentDetailesViewBody()
    );
  }
}