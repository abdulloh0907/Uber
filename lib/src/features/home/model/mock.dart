import 'dart:convert';
import 'package:nectar/src/features/home/model/model.dart';


class FoodRepository {
  // Fake JSON ma'lumot
  Future<List<Food>> getFoods() async {
    await Future.delayed(const Duration(milliseconds: 500)); 
    final jsonData = jsonDecode(_data);
    final List list = jsonData['foods'];
    return list.map((e) => Food.fromJson(e)).toList();
  }
}

const String _data = '''
{
  "foods": [
    {
      "id": 1,
      "name": "Burger & Mushroom",
      "description": "Juicy grilled burger with mushrooms",
      "image": "https://plus.unsplash.com/premium_photo-1692833837064-c3fb26296a4e",
      "rating": 4.7
    },
    {
      "id": 2,
      "name": "Fried Prawns",
      "description": "Crispy golden fried prawns",
      "image": "https://images.unsplash.com/photo-1514944288352-fffac99f0bdf",
      "rating": 4.1
    },
    {
      "id": 10,
      "name": "Uzbek Foods",
      "description": "Plov, Samsa, Manti, Mastava",
      "image": "https://images.unsplash.com/photo-1671048116858-e8ef69175b2d",
      "rating": 4.9
    }
  ]
}
''';
