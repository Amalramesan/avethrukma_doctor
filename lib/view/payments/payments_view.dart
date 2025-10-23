import 'package:doctor_avetarukma/view/payments/widget/payment_list_widget.dart';
import 'package:doctor_avetarukma/view/payments/widget/payment_top_section_widget.dart';
import 'package:flutter/material.dart';

class PaymentsView extends StatelessWidget {
  const PaymentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [PaymentTopSectionWidget(), PaymentListWidget()]),
    );
  }
}
