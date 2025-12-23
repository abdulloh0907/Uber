import 'package:flutter/material.dart';

Widget menuItem(String name, String price) {
    return Card(
      margin:  EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(name),
        trailing: Text(
          price,
          style:  TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
      ),
    );
  }
