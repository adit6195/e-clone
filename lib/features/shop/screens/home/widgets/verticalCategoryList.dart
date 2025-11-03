import 'package:e_clone/features/shop/screens/home/widgets/categoryImageText.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: dark? EColors.black:Colors.white,
      height: EHelperFunctions.screenHeight()*0.1,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_,index){
        
        return CategoryImageText(image: EImages.shoeIcon,imgClr: dark? Colors.white:EColors.black,title: "Shoes",onTap: () {
          
        },);
      }),
    );
  }
}