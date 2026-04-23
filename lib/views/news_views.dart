import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_list_view.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  final List<CategoryModel> categories = const [
    CategoryModel(categoryName: 'Business', imageUrl: 'assets/business.avif'),
    CategoryModel(
      categoryName: 'Entertainment',
      imageUrl: 'assets/entertainment.avif',
    ),
    CategoryModel(categoryName: 'General', imageUrl: 'assets/general.avif'),
    CategoryModel(categoryName: 'Health', imageUrl: 'assets/health.avif'),
    CategoryModel(categoryName: 'Science', imageUrl: 'assets/science.avif'),
    CategoryModel(categoryName: 'Sports', imageUrl: 'assets/sports.avif'),
    CategoryModel(
      categoryName: 'Technology',
      imageUrl: 'assets/technology.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'News',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Cloud',
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: CategoriesListView(categories: categories),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
            const NewsListViewBuilder(category: 'general'),
          ],
        ),
      ),
    );
  }
}
