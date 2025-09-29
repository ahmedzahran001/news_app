import 'package:flutter/material.dart';
import 'package:news_me/classes/article_model.dart';

class NewsBox extends StatelessWidget {
  const NewsBox({super.key, required this.articleModel});

  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: Image.network(
            articleModel.image ??
                'https://upload.wikimedia.org/wikipedia/commons/d/d1/Image_not_available.png',
            height: 200,
            width: double.infinity,
            fit: BoxFit.fill,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                'news_me/images/1.webp', // صورة محلية كبديل
                height: 200,
                width: double.infinity,
                fit: BoxFit.fill,
              );
            },
          ),
        ),
        const SizedBox(
          height: 1,
        ),
        Text(
          articleModel.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          articleModel.description ?? " ",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFFFA600),
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
