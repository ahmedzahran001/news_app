import 'package:flutter/material.dart';
import 'package:news_me/classes/category_class.dart';
import 'package:news_me/widgets/category_card.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});

  final List<CategoryClass> categories = const [
    CategoryClass(name: 'General', image: 'images/general.png'),
    CategoryClass(name: 'Technology', image: 'images/technology.jpeg'),
    CategoryClass(name: 'Entertainment', image: 'images/entertaiment.avif'),
    CategoryClass(name: 'Business', image: 'images/business.png'),
    CategoryClass(name: 'Health', image: 'images/health.avif'),
    CategoryClass(name: 'Science', image: 'images/science.avif'),
    CategoryClass(name: 'Sports', image: 'images/sports.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 105,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(
            category: categories[index],
          );
        },
      ),
    );
  }
}
