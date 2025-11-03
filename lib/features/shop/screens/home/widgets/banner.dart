import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_clone/features/authentication/controllers/home_controller.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ImageBanner extends StatelessWidget {
  const ImageBanner({
    super.key,
    required this.imageUrl,
    this.isNetworkImage = false,
    this.onTap,
    this.fit = BoxFit.cover, // Updated to BoxFit.cover
  });

  final String imageUrl;
  final bool isNetworkImage;
  final VoidCallback? onTap;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Image(
        image: isNetworkImage
            ? NetworkImage(imageUrl)
            : AssetImage(imageUrl) as ImageProvider,
        fit: fit, // Cover while maintaining aspect ratio
      ),
    );
  }
}

class BannerDot extends StatelessWidget {
  const BannerDot({
    required this.banners,
    super.key,
  });
  final List<String> banners;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Positioned(
      bottom: EHelperFunctions.screenHeight()*0.1,
      left: EHelperFunctions.screenWidth()*0.36,
      child:
      
      Obx(
        ()=> Row(
          children: [
            for(int i = 0; i<banners.length;i++)
            Padding(
              padding: EdgeInsets.symmetric(horizontal:EHelperFunctions.screenWidth()*0.01),
              child: Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    shape: BoxShape.circle,
                    color: controller.carousalCurrentIndex.value == i?Colors.teal[900]:Colors.white 
                        ),
              ),
            ),
          ],
        ),
      ));
  }
}

class BannerSlider extends StatelessWidget {
  const BannerSlider({
    super.key,
    required this.banners,
  });
      final List<String> banners;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return CarouselSlider(
      options: CarouselOptions(
        viewportFraction:1.0,
        height: EHelperFunctions.screenHeight() * 0.39, 
        onPageChanged: (index, _) => controller.updatePageIndicator(index),
      ),
      items: banners.map((url)=> ImageBanner(imageUrl: url)).toList()
    );
  }
}

