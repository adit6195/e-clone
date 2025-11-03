import 'package:e_clone/common/styles/shadow.dart';
import 'package:e_clone/common/widgets/products/product_price_text.dart';
import 'package:e_clone/common/widgets/products/product_title.dart';
import 'package:e_clone/features/shop/screens/home/widgets/banner.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/constants/sizes.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EProductCardVertical extends StatelessWidget {
  const EProductCardVertical({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: EHelperFunctions.screenWidth()*0.02,vertical: EHelperFunctions.screenHeight()*0.01),
      child: Container(
        width: EHelperFunctions.screenWidth() * 0.45,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
      boxShadow: [EShadowStyle.verticalProductShadow],
      borderRadius: BorderRadius.circular(ESizes.productImageRadius),
      color: dark ? EColors.black : EColors.white,
        ),
        child: Column(
      children: [
        Flexible(
          child: Container(
            height: EHelperFunctions.screenHeight() * 0.2,
            decoration: BoxDecoration(
              color: dark ? Colors.black : EColors.light,
              borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
            ),
            child: Stack(
              children: [
                const ImageBanner(imageUrl: EImages.productImage1),
                Positioned(
                  top: 5,
                  left: 5,
                  child: Container(
                    height: EHelperFunctions.screenHeight() * 0.05625,
                    width: EHelperFunctions.screenWidth() * 0.125,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Center(
                      child: Text(
                        '25%',
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: EHelperFunctions.screenHeight() * 0.01,
            horizontal: EHelperFunctions.screenWidth() * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EProductTitle(title: "Green Nike Air Shoes", smallSize: true),
              SizedBox(height: EHelperFunctions.screenHeight() * 0.0005),
              Row(
                children: [
                  Text(
                    "Nike",
                    style: Theme.of(context).textTheme.labelSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: ESizes.xs),
                  const Icon(
                    Iconsax.verify,
                    color: EColors.primary,
                    size: ESizes.iconXs,
                  ),
                ],
              ),
              const SizedBox(height: ESizes.spaceBtwItems / 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const EProductPriceText(price: "500"),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: dark ? Colors.white : Colors.black, width: 0.5),
                      color: EColors.buttonPrimary,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(ESizes.cardRadiusMd),
                        bottomRight: Radius.circular(ESizes.productImageRadius),
                      ),
                    ),
                    child: SizedBox(
                      height: EHelperFunctions.screenHeight() * 0.047,
                      width: EHelperFunctions.screenWidth() * 0.088,
                      child: Center(
                        child: Icon(
                          Iconsax.add,
                          color: dark ? Colors.white : EColors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
        ),
      ),
    );

  }
}



