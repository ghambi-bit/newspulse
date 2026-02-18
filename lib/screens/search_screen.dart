import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/news_service.dart';
import '../widgets/article_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final NewsService _newsService = NewsService();
  final TextEditingController _controller = TextEditingController();
  List<Article> _articles = [];

  Future<void> _searchNews() async {
    if (_controller.text.isEmpty) return;
    final results = await _newsService.searchNews(_controller.text);
    setState(() => _articles = results);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Search news...',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: _searchNews,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        Expanded(
          child: _articles.isEmpty
              ? const Center(child: Text('Search for something'))
              : ListView.builder(
                  itemCount: _articles.length,
                  itemBuilder: (context, i) =>
                      ArticleCard(article: _articles[i]),
                ),
        ),
      ],
    );
  }
}
