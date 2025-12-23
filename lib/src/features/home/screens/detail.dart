import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/core/colors/app_colors.dart';
import 'package:nectar/src/features/home/screens/home_screen.dart';
import 'package:nectar/src/features/home/widgets/menu_widget.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required Food food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(
        icon:SvgPicture.asset(Assets.icons.back),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      ),
      body: SafeArea(
        child: ListView(
          children: [
            
            Image.network(
              'https://images.unsplash.com/photo-1600891964599-f61ba0e24092',
              height: 220,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                   Text(
                    "Lazzapam Pizza & Pub",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                   SizedBox(height: 4),
                   Text(
                    "Fast food • Pizza • Burger",
                    style: TextStyle(color: Colors.grey),
                  ),
                   SizedBox(height: 16),

                  
                  sectionTitle("Most Popular"),
                  menuItem("Margherita Pizza", "\$8.99"),
                  menuItem("Pepperoni Pizza", "\$10.99"),
                  menuItem("BBQ Chicken Pizza", "\$11.99"),

                   SizedBox(height: 16),

                  
                  sectionTitle("Salads"),
                  menuItem("Caesar Salad", "\$6.99"),
                  menuItem("Greek Salad", "\$7.49"),
                  
                  SizedBox(height: 12,),
                  Text("I love going to the burger restaurant near my house.They make delicious burgers with fresh ingredients.The buns are soft and the meat is juicy.Their fries are crispy and tasty.I always order a cold drink with my meal.The staff is friendly and the place is clean.It is a great place to eat with friends and family.I love going to the burger restaurant near my house.They make delicious burgers with fresh ingredients.The buns are soft and the meat is juicy.Their fries are crispy and tasty.I always order a cold drink with my meal.The staff is friendly and the place is clean.It is a great place to eat with friends and family.I love going to the burger restaurant near my house.They make delicious burgers with fresh ingredients.The buns are soft and the meat is juicy.Their fries are crispy and tasty.I always order a cold drink with my meal.The staff is friendly and the place is clean.It is a great place to eat with friends and family.",
                  style: GoogleFonts.roboto(fontWeight: FontWeight.w800,color: AppColors.black,fontSize: 14),
                  )
                ],
              ),
            ),
          
          ],
        ),
      ),
      );
    
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style:  TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
