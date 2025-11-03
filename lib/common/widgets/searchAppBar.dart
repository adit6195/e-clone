import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/sizes.dart';
import 'package:e_clone/utils/device/device_utility.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget{
  const SearchAppBar({
    super.key,
    required this.dark,
    this.backgroundColor = Colors.transparent,
    this.backgroundgrad = EColors.appBarGradient,

  });

  final bool dark;
  final Color? backgroundColor;
  final Gradient? backgroundgrad; 

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor,
      flexibleSpace: Container(
        decoration: BoxDecoration(
            gradient: backgroundgrad),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: ESizes.defaultSpace, vertical: ESizes.xs),
          child: Container(
            width: EDeviceUtils.getScreenWidth(context),
            padding: const EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
            decoration: BoxDecoration(
              border: Border.all(color: dark? Colors.white : Colors.black),
            borderRadius: BorderRadius.circular(10),
            color: dark? EColors.black : Colors.white,
            ),
            child: Row(
              children: [
              const Icon(Iconsax.search_normal),
              SizedBox(
                width: EHelperFunctions.screenWidth()*0.05,
              ),
              Text("Search E-Clone.in",style: Theme.of(context).textTheme.bodySmall,)
            ],),
          ),
        ),
      ),
      ),
      
      elevation: 1,
    );
  }
   @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}