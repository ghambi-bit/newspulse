import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'news_feed_screen.dart';
import 'search_screen.dart';
import 'bookmarks_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;

  const HomeScreen({Key? key, required this.onThemeChanged}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String? _selectedCategory;
  List<String> _selectedInterests = [];

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedInterests = prefs.getStringList('interests') ?? [];
    });
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return NewsFeedScreen(
          category: _selectedCategory,
          interests: _selectedInterests,
        );
      case 1:
        return SearchScreen();
      case 2:
        return BookmarksScreen();
      case 3:
        return ProfileScreen(
          onThemeChanged: widget.onThemeChanged,
          onInterestsChanged: (interests) {
            setState(() {
              _selectedInterests = interests;
            });
          },
        );
      default:
        return NewsFeedScreen(category: _selectedCategory, interests: [],);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
              title: const Text('NewsPulse', style: TextStyle(fontWeight: FontWeight.bold)),
              actions: [
                PopupMenuButton<String>(
                  icon: const Icon(Icons.filter_list),
                  onSelected: (value) {
                    setState(() {
                      _selectedCategory = value == 'all' ? null : value;
                    });
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'all', child: Text('All News')),
                    const PopupMenuItem(value: 'technology', child: Text('Technology')),
                    const PopupMenuItem(value: 'business', child: Text('Business')),
                    const PopupMenuItem(value: 'sports', child: Text('Sports')),
                    const PopupMenuItem(value: 'entertainment', child: Text('Entertainment')),
                    const PopupMenuItem(value: 'health', child: Text('Health')),
                    const PopupMenuItem(value: 'science', child: Text('Science')),
                  ],
                ),
              ],
            )
          : null,
      body: _buildBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
