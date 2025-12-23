import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/core/colors/app_colors.dart';
import 'package:nectar/src/features/account/widgets/menu.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(19),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.grey,
            child: Icon(Icons.person,color:Color(0XFFC0C0C0),),
          ) ,
          title: Text("John Doe",style: GoogleFonts.roboto(fontSize: 18,fontWeight: FontWeight.w400),),
          ),
        
       body: ListView(
        children: [
          SizedBox(height: 11,),
          accountMenu(iconPath: Assets.icons.order, title: "Orders"),
          accountMenu(iconPath: Assets.icons.heart2, title: "Your favourites"),
          accountMenu(iconPath: Assets.icons.rating2, title: "Restaurant Rewards"),
          accountMenu(iconPath: Assets.icons.wallet, title: "Wallet"),
          accountMenu(iconPath: Assets.icons.gift, title: "Send a gift"),
          accountMenu(iconPath: Assets.icons.business, title: "Business preferences",subtitle: "Make work meals quicker and easier"),
          accountMenu(iconPath: Assets.icons.help, title: "Help"),
          accountMenu(iconPath: Assets.icons.skidka, title: "Promotions"),
          accountMenu(iconPath: Assets.icons.aksiya, title: "Uber Pass",subtitle: "Join free for 1 month"),
          accountMenu(iconPath: Assets.icons.korzinka2, title: "Deliver with Uber"),
          accountMenu(iconPath: Assets.icons.settings, title: "Settings"),    
        SizedBox(height: 30,),
        Text("About",style: GoogleFonts.roboto(color: AppColors.black,fontSize: 12,fontWeight: FontWeight.w400),)
        ],
       ),
      ),
    );
  }
}

