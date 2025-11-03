import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class Features extends StatelessWidget {
  const Features({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: Container(
        width: EHelperFunctions.screenWidth(),
        height: EHelperFunctions.screenHeight()*0.08,
        color: dark? EColors.black:Colors.white,
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: EHelperFunctions.screenWidth()*0.01),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orange
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Iconsax.truck),
                ),
              ),
            ),
            Text("FREE DELIVERY\nON FIRST ORDER",style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: EHelperFunctions.screenWidth()*0.01),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orange
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.payments),
                ),
              ),
            ),
            Text("PAY ON\nDELIVERY",style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: EHelperFunctions.screenWidth()*0.01),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orange
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Iconsax.rotate_left),
                ),
              ),
            ),
            Text("EASY\nRETURNS",style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12))
          ],
        ),
      )
    );
  }
}