import 'package:e_clone/features/shop/screens/Cart/cart.dart';
import 'package:e_clone/features/shop/screens/home/home.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final controller = Get.put(NavigationController());
    return Scaffold(
      bottomNavigationBar: 
      NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorShape: null,
          indicatorColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
           (Set<WidgetState> states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    fontSize: 12, // Font size for the selected label
                    fontWeight: FontWeight.bold, // Bold font for selected label
                    color: Colors.cyan, // Color for selected label
                  );
                } else {
                  return TextStyle(
                    fontSize: 12, // Font size for the unselected label
                    color: dark ? Colors.grey: Colors.black, // Color for unselected label
                  );
                }
              },
           ),
           iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
              (Set<WidgetState> states) {
                if (states.contains(WidgetState.selected)) {
                  return const IconThemeData(
                    color: Colors.cyan, // Color for selected icon
                    size: 24, // Size for selected icon
                  );
                } else {
                  return IconThemeData(
                    color: dark? Colors.grey:Colors.black, // Color for unselected icon
                    size: 24, // Size for unselected icon
                  );
                }
              },
        ),
        ),
        child: Obx(
        ()=> NavigationBar(
          
          height: 58,
          elevation: 0,
          backgroundColor: dark ? EColors.black : Colors.white,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index)=>controller.selectedIndex.value=index,
          destinations: const[
            NavigationDestination(icon: Icon(Iconsax.home_15,),label: "Home"),
            NavigationDestination(icon: Icon(Icons.person_2_outlined),label: "You"),
            NavigationDestination(icon: Icon(Iconsax.more_2 ), label: "More"),
            NavigationDestination(icon: Icon(Icons.shopping_cart_outlined),label: "Cart"),
            NavigationDestination(icon: Icon(Iconsax.menu_1),label: "Menu")
          ],
        ),
      ),
      ),
      body: Obx(()=> controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController{
  final Rx<int> selectedIndex = 0.obs;
  final screens = [
    const HomeScreen(),
    Container(color: Colors.amber,),
    Container(color: Colors.red),
    Container(color: Colors.blue),
    const CartScreen(),
    Container(color: Colors.deepOrangeAccent,)
  ];
}