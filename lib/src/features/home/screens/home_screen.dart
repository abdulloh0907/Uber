import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nectar/src/core/colors/app_colors.dart';
import 'package:nectar/src/features/home/screens/detail.dart';

class Food {
  final int id;
  final String name;
  final String description;
  final String image;
  final double rating;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
  });
}

final List<Food> foods = [
  Food(
    id: 1,
    name: "Burger & Mushroom",
    description: "Juicy grilled burger with mushrooms",
    image: "https://plus.unsplash.com/premium_photo-1692833837064-c3fb26296a4e",
    rating: 4.7,
  ),
  Food(
    id: 2,
    name: "Fried Prawns",
    description: "Crispy golden fried prawns",
    image: "https://images.unsplash.com/photo-1514944288352-fffac99f0bdf",
    rating: 4.1,
  ),
  Food(
    id: 3,
    name: "Sushi Mix Plate",
    description: "Assorted sushi with fresh ingredients",
    image: "https://images.unsplash.com/photo-1553621042-f6e147245754",
    rating: 4.4,
  ),
  Food(
    id: 4,
    name: "Ethiopian Stew",
    description: "Traditional Ethiopian vegetable stew",
    image: "https://images.unsplash.com/photo-1666819632298-fe15dc7d4c34",
    rating: 4.6,
  ),
  Food(
    id: 5,
    name: "Racy Restaurant Salad",
    description: "Fresh salad with mixed greens and dressing",
    image: "https://images.unsplash.com/photo-1600335895229-6e75511892c8",
    rating: 4.7,
  ),
  Food(
    id: 6,
    name: "Avocado Cheesecake",
    description: "Creamy avocado dessert with crust",
    image: "https://plus.unsplash.com/premium_photo-1726718421314-91dcf88ca873",
    rating: 4.5,
  ),
  Food(
    id: 7,
    name: "Volcano Pizza",
    description: "Spicy pizza with melted cheese",
    image: "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38",
    rating: 4.6,
  ),
  Food(
    id: 8,
    name: "Chicken Donut",
    description: "Savory donut stuffed with chicken",
    image: "https://images.unsplash.com/photo-1527515545081-5db817172677",
    rating: 4.2,
  ),
  Food(
    id: 9,
    name: "Pizza & Burger",
    description: "Classic pizza and burger combo",
    image: "https://images.unsplash.com/photo-1700513971603-eda40374ba0a",
    rating: 4.5,
  ),
  Food(
    id: 10,
    name: "Uzbek Foods",
    description: "Plov, Samsa, Manti, Mastava",
    image: "https://images.unsplash.com/photo-1671048116858-e8ef69175b2d",
    rating: 4.9,
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tashkent",style: GoogleFonts.poppins(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.bold),)),
      body: ListView.builder(
        padding:  EdgeInsets.all(16),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(food: food),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 354,
                  height: 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      food.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                 SizedBox(height: 8),
                Text(
                  food.name,
                  style:  TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                     Icon(Icons.star, color: Colors.orange, size: 18),
                     SizedBox(width: 4),
                    Text(food.rating.toString()),
                  ],
                ),
                 SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
