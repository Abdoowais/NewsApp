import 'package:flutter/material.dart';
import 'package:news_app/models/categoryModel.dart';
import 'package:news_app/widgets/constants.dart';

class Categorywidget extends StatelessWidget {
  const Categorywidget({super.key, required this.categorymodel});
  final Categorymodel categorymodel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: CircleAvatar(
        radius: 50,
        backgroundImage: NetworkImage(testImage),
        child: Text(
          categorymodel.title,
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}
