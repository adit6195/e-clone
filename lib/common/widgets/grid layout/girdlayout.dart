import 'package:e_clone/utils/constants/sizes.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EGridLayout extends StatelessWidget {
  const EGridLayout({
    super.key,
    required this.dark,
    this.mainAxisExtent = 288,
    required this.itemCount,
    required this.itemBuilder,
  });

  final bool dark;
  final double? mainAxisExtent;
  final int itemCount;
  final Widget? Function(BuildContext, int) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: itemCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing:
                ESizes.gridViewSpacing / EHelperFunctions.screenHeight(),
            crossAxisSpacing:
                ESizes.gridViewSpacing / EHelperFunctions.screenWidth(),
            mainAxisExtent: mainAxisExtent),
        itemBuilder: itemBuilder);
  }
}
