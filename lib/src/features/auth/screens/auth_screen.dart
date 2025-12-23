import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/core/colors/app_colors.dart';
import 'package:nectar/src/features/home/screens/home_screen.dart';
import 'package:nectar/src/utils/service/get_storage.dart';



class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  _AuthScreen createState() => _AuthScreen();
}

class _AuthScreen extends State<AuthScreen> {
  Country? selectedCountry;
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedCountry = Country(
      phoneCode: "998",
      countryCode: "uz",
      e164Sc: 0,
      geographic: true,
      level: 1,
      name: "Uzbekistan",
      example: "998 99 999 99 99",
      displayName: "Uzbekistan",
      displayNameNoCountryCode: "Uzbekistan",
      e164Key: "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              'Enter your mobile number',
              style: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      showPhoneCode: true,
                      onSelect: (Country country) {
                        setState(() {
                          selectedCountry = country;
                        });
                      },
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Text(selectedCountry?.flagEmoji ?? "uz"),
                        SizedBox(width: 12),
                        Text("+${selectedCountry?.phoneCode ?? '998'}"),
                        Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: "Mobile number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
           Container(
  height: 50,
  width: double.infinity,
  decoration: BoxDecoration(
    color: AppColors.black,
  ),
  child: InkWell(
    onTap: () async {
        final phone = "+${selectedCountry?.phoneCode}${phoneController.text}";
        await StorageService.writeData(key: "phone_number", value: phone);
       print("Saqlangan raqam: $phone");

      Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (context) => HomeScreen()));
    },
    child: Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Next",
            style: GoogleFonts.roboto(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 128),
          SvgPicture.asset(Assets.icons.next),
        ],
      ),
    ),
  ),
),

            SizedBox(height: 20),
             Text(
              "By proceeding, you consent to get calls, Whatsapp or SMS messages, including by automated means, from Uber and its affiliates to the number provided.",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 12, color:AppColors.grey),
            ),
            Text("or"),
            SizedBox(height: 20),
           Container(
          height: 55,
          width: 345,
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.black
            )
          ),
          child: Padding(
            padding:  EdgeInsets.all(15),
            child: Row(
              children: [
                
                SvgPicture.asset(Assets.icons.google),
                SizedBox(width:60 ,),
                Text("Countinue with google")
            
              ],
            ),
          ),
           ),
          
           
          ],
        ),
      ),
    );
  }
}
