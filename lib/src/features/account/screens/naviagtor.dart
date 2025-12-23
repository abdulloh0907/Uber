import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/features/account/screens/account_screen.dart';
import 'package:nectar/src/features/home/screens/home_screen.dart';

class NavigatorScreen extends StatefulWidget {
  const NavigatorScreen({super.key});

  @override
  State<NavigatorScreen> createState() => _NavigatorScreenState();
}

class _NavigatorScreenState extends State<NavigatorScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
     HomeScreen(),
    Center(child: Text("Search Page", style: TextStyle(fontSize: 24))),
     AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages, 
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.home,
             
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.search,
              
            ),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.profile,
              
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
