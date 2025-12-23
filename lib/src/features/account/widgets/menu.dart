import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nectar/src/core/colors/app_colors.dart';

Widget accountMenu({
  required String iconPath,
  required String title,
  String? subtitle, 
}) {
  return ListTile(
    leading: SvgPicture.asset(iconPath),
    title: Text(title, style: GoogleFonts.roboto(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.black),),
    subtitle: subtitle == null ? null :Text(subtitle, style:GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.lightgreen) ,),
);
            
}
