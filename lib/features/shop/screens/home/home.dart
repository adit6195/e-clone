import 'package:e_clone/common/widgets/grid%20layout/girdlayout.dart';
import 'package:e_clone/common/widgets/products/product_card_vertical.dart';
import 'package:e_clone/common/widgets/searchAppBar.dart';
import 'package:e_clone/features/shop/screens/home/widgets/banner.dart';
import 'package:e_clone/features/shop/screens/home/widgets/features.dart';
import 'package:e_clone/features/shop/screens/home/widgets/verticalCategoryList.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Colors.black : Colors.grey,
      //App Bar
      appBar: SearchAppBar(dark: dark),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: EHelperFunctions.screenHeight() * 0.000005,
            ),
            //Vertical Categories
            CategoriesList(dark: dark),
            SizedBox(
              height: EHelperFunctions.screenHeight() * 0.01,
            ),
            Stack(children: [
              //Images
              const BannerSlider(banners: [
                EImages.banner1,
                EImages.banner2,
                EImages.banner3,
                EImages.banner4,
                EImages.banner5,
                EImages.banner6,
              ]),
              //Images Indicator
              const BannerDot(
                banners: [
                  EImages.banner1,
                  EImages.banner2,
                  EImages.banner3,
                  EImages.banner4,
                  EImages.banner5,
                  EImages.banner6,
                ],
              ),
              //Features
              Features(dark: dark)
            ]),
            SizedBox(
              height: EHelperFunctions.screenHeight() * 0.01,
            ),
            Container(
                width: EHelperFunctions.screenWidth(),
                color: dark ? EColors.black : Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: EHelperFunctions.screenWidth() * 0.02,
                          vertical: EHelperFunctions.screenHeight() * 0.01),
                      child: Text(
                        "Popular Products",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    EGridLayout(
                        dark: dark,
                        itemBuilder: (_, index) =>
                            EProductCardVertical(dark: dark),
                        itemCount: 4),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
