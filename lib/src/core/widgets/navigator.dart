import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/features/account/screens/account_screen.dart';
import 'package:nectar/src/features/home/screens/home_screen.dart';

class Navigator extends StatefulWidget {
  const Navigator({super.key});

  @override
  State<Navigator> createState() => _NavigatorState();
}

class _NavigatorState extends State<Navigator> {
  int currentIndex = 0;

  final List<Widget> pages =  [
    HomeScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items:  [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(Assets.icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon:  SvgPicture.asset(Assets.icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon:  SvgPicture.asset(Assets.icons.profile),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
