import 'package:flutter/material.dart';

class EProductPriceText extends StatelessWidget {
  const EProductPriceText({
    super.key, this.currencySign = "₹", required this.price, this.maxLines = 1, this.linethrough = false, this.isLarge = true
  });

  final String currencySign, price;
  final int maxLines;
  final bool isLarge;
  final bool linethrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySign+price,
      style: 
      
      isLarge?
      Theme.of(context)
          .textTheme
          .titleMedium!
          .copyWith(color: Colors.red[600], fontWeight: FontWeight.w400).apply(decoration: linethrough?TextDecoration.lineThrough:null)
    :
Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(color: Colors.red[600], fontWeight: FontWeight.w400).apply(decoration: linethrough?TextDecoration.lineThrough:null)    );
  }
}