
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class CategoryImageText extends StatelessWidget {
  const CategoryImageText({
    super.key, required this.image, required this.imgClr, required this.title, this.onTap,
  });

  final String image, title;
  final Color imgClr;
  final void Function()? onTap;
  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: EHelperFunctions.screenWidth()*0.015),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                // color: Colors.white,
                borderRadius: BorderRadius.circular(100)
              ),
              child: Center(
                child: Image(image: AssetImage(image),fit: BoxFit.cover,color: imgClr)
              ),
              
            ),
            SizedBox(height: EHelperFunctions.screenHeight()*0.007),
            SizedBox(width: EHelperFunctions.screenWidth()*0.12,child: Text(title,style: Theme.of(context).textTheme.labelSmall,maxLines: 1,overflow: TextOverflow.ellipsis,))
            
          ],
        ),
      ),
    );
  }
}