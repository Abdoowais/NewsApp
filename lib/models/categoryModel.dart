import 'package:news_app/widgets/constants.dart';

class Categorymodel {
  final String title;
  final String image;

  Categorymodel({required this.title, required this.image});
}

List<Categorymodel> categories = [
  Categorymodel(title: "general", image: testImage),
  Categorymodel(title: "facts", image: testImage),
  Categorymodel(title: "sports", image: testImage),
  Categorymodel(title: "health", image: testImage),
  Categorymodel(title: "science", image: testImage),
];
